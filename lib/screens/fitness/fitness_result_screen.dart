import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/athlete_profile_models.dart';
import '../../services/fitness_service.dart';
import '../../theme/app_colors.dart';
import 'fitness_knowledge_data.dart';

/// Displays the final assessment result clearly in plain language, explains
/// what it means, provides useful feedback, and saves to Cloud Firestore.
class FitnessResultScreen extends StatefulWidget {
  const FitnessResultScreen({
    super.key,
    required this.uid,
    required this.spec,
    this.exercise,
    required this.resultValue,
    required this.unit,
    required this.calibrated,
    required this.assessmentSource,
    required this.feedback,
    this.secondaryMetrics,
  });

  final String uid;
  final FitnessTestSpec spec;
  final StrengthExerciseSpec? exercise;
  final double resultValue;
  final String unit;
  final bool calibrated;
  final String assessmentSource;
  final List<String> feedback;
  final Map<String, dynamic>? secondaryMetrics;

  @override
  State<FitnessResultScreen> createState() => _FitnessResultScreenState();
}

class _FitnessResultScreenState extends State<FitnessResultScreen> {
  final FitnessService _service = FitnessService();
  final TextEditingController _notesCtrl = TextEditingController();
  bool _isSaving = false;
  bool _showDetails = false;

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    final testName = widget.exercise != null
        ? '1RM – ${widget.exercise!.name}'
        : widget.spec.name;

    try {
      await _service.saveAssessment(
        FitnessAssessmentRecord(
          uid: widget.uid,
          category: widget.spec.category,
          testName: testName,
          resultValue: widget.resultValue,
          unit: widget.unit,
          notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
          exerciseId: widget.exercise?.id,
          calibrationUsed: widget.calibrated,
          secondaryMetrics: widget.secondaryMetrics,
          feedback: widget.feedback,
          assessmentSource: widget.assessmentSource,
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Result saved to your profile.'),
            backgroundColor: Color(0xFF16A34A),
          ),
        );
      var popped = 0;
      Navigator.of(context).popUntil((route) => route.isFirst || popped++ >= 3);
    } on FirebaseException catch (e) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.code == 'permission-denied'
                ? 'Please sign in again to save your result.'
                : 'Could not save right now. Please try again.',
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save right now. Please try again.'),
        ),
      );
    }
  }

  String _simpleMeaning() {
    if (widget.spec.resultExplanation.isNotEmpty) {
      return widget.spec.resultExplanation;
    }
    return 'Your final ${widget.spec.shortName} score is ${widget.resultValue.toStringAsFixed(1)} ${widget.unit}.';
  }

  @override
  Widget build(BuildContext context) {
    final formattedValue = widget.unit == 'catches'
        ? widget.resultValue.round().toString()
        : widget.resultValue.toStringAsFixed(1);

    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      appBar: AppBar(
        backgroundColor: AppColors.darkNavy,
        foregroundColor: AppColors.white,
        elevation: 0,
        title: const Text('Your Result'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.darkNavy, AppColors.navySurface],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    // Clear final score card
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.cardNavy,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.greenAccent.withValues(alpha: 0.65),
                          width: 1.4,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.greenAccent.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  color: Colors.greenAccent,
                                  size: 16,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'Assessment Complete',
                                  style: TextStyle(
                                    color: Colors.greenAccent,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            widget.exercise != null
                                ? '${widget.exercise!.muscleGroup} · ${widget.exercise!.name}'
                                : widget.spec.name,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.mutedWhite,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                formattedValue,
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 52,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                widget.unit,
                                style: const TextStyle(
                                  color: AppColors.electricBlueBright,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Plain-language explanation card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cardNavy,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                color: AppColors.electricBlueBright,
                                size: 19,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'What This Means',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _simpleMeaning(),
                            style: const TextStyle(
                              color: AppColors.mutedWhite,
                              fontSize: 14,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.feedback.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.cardNavy,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppColors.inputBorder),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(
                                  Icons.tips_and_updates_outlined,
                                  color: AppColors.electricBlueBright,
                                  size: 19,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Helpful Feedback',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            ...widget.feedback.map(
                              (line) => Padding(
                                padding: const EdgeInsets.only(bottom: 7),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(
                                      Icons.check_circle_outline_rounded,
                                      size: 16,
                                      color: AppColors.electricBlueBright,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        line,
                                        style: const TextStyle(
                                          color: AppColors.mutedWhite,
                                          fontSize: 13.5,
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _notesCtrl,
                      maxLines: 2,
                      style: const TextStyle(color: AppColors.white),
                      decoration: InputDecoration(
                        labelText: 'Notes (Optional)',
                        hintText: 'How did it feel? Shoes, surface, or tips',
                        hintStyle: const TextStyle(color: AppColors.hintWhite),
                        labelStyle: const TextStyle(
                          color: AppColors.mutedWhite,
                        ),
                        filled: true,
                        fillColor: AppColors.inputFill,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    if (widget.secondaryMetrics != null &&
                        widget.secondaryMetrics!.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.cardNavy.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppColors.inputBorder.withValues(alpha: 0.6),
                          ),
                        ),
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () =>
                                  setState(() => _showDetails = !_showDetails),
                              borderRadius: BorderRadius.circular(14),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 11,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.analytics_outlined,
                                      size: 16,
                                      color: AppColors.mutedWhite,
                                    ),
                                    const SizedBox(width: 8),
                                    const Expanded(
                                      child: Text(
                                        'Measurement Details',
                                        style: TextStyle(
                                          color: AppColors.mutedWhite,
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      _showDetails
                                          ? Icons.expand_less_rounded
                                          : Icons.expand_more_rounded,
                                      color: AppColors.mutedWhite,
                                      size: 18,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (_showDetails) ...[
                              const Divider(
                                color: AppColors.inputBorder,
                                height: 1,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  children: [
                                    _DetailRow(
                                      label: 'Method',
                                      value: widget.assessmentSource,
                                    ),
                                    ...widget.secondaryMetrics!.entries
                                        .where(
                                          (e) =>
                                              e.value is num ||
                                              e.value is String ||
                                              e.value is bool,
                                        )
                                        .map(
                                          (e) => _DetailRow(
                                            label: _humanizeKey(e.key),
                                            value: '${e.value}',
                                          ),
                                        ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton.icon(
                    onPressed: _isSaving ? null : _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF16A34A),
                      foregroundColor: AppColors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: _isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.white,
                            ),
                          )
                        : const Icon(Icons.save_rounded),
                    label: Text(
                      _isSaving ? 'Saving...' : 'Save Result',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _humanizeKey(String raw) {
    final cleaned = raw.replaceAll('_', ' ');
    if (cleaned.isEmpty) return raw;
    return cleaned[0].toUpperCase() + cleaned.substring(1);
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.hintWhite,
                fontSize: 12.5,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: AppColors.mutedWhite,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
