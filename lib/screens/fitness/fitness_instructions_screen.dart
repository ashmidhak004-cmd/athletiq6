import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import 'fitness_camera_screen.dart';
import 'fitness_knowledge_data.dart';

/// Guided, one-step-at-a-time athlete-friendly setup & instruction flow
/// for all six AthletiQ Fitness Assessments.
class FitnessInstructionsScreen extends StatefulWidget {
  const FitnessInstructionsScreen({
    super.key,
    required this.uid,
    required this.spec,
  });

  final String uid;
  final FitnessTestSpec spec;

  @override
  State<FitnessInstructionsScreen> createState() =>
      _FitnessInstructionsScreenState();
}

class _FitnessInstructionsScreenState extends State<FitnessInstructionsScreen> {
  static const int _totalSteps = 5;
  static const List<String> _stepLabels = [
    'About',
    'Setup',
    'Phone',
    'Position',
    'Go',
  ];

  int _currentStep = 0;
  StrengthExerciseSpec? _selectedExercise;
  bool _showEndPose = false;
  bool _showReferences = false;

  @override
  void initState() {
    super.initState();
    if (widget.spec.id == 'one_rm') {
      _selectedExercise = FitnessKnowledgeData.strengthExercises.first;
    }
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
    } else {
      _startAssessment();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  void _startAssessment() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FitnessCameraScreen(
          uid: widget.uid,
          spec: widget.spec,
          exercise: _selectedExercise,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;
    final exercise = _selectedExercise;
    final isLastStep = _currentStep == _totalSteps - 1;

    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      appBar: AppBar(
        backgroundColor: AppColors.darkNavy,
        foregroundColor: AppColors.white,
        elevation: 0,
        title: Text(spec.shortName),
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
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                child: _StepProgressHeader(
                  currentStep: _currentStep,
                  labels: _stepLabels,
                  onTapStep: (index) => setState(() => _currentStep = index),
                ),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.05, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: ListView(
                    key: ValueKey<String>(
                      'step-$_currentStep-${exercise?.id ?? ''}',
                    ),
                    padding: const EdgeInsets.all(20),
                    children: [_buildStepContent(spec, exercise)],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
                decoration: BoxDecoration(
                  color: AppColors.darkNavy.withValues(alpha: 0.92),
                  border: Border(
                    top: BorderSide(
                      color: AppColors.inputBorder.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    if (_currentStep > 0) ...[
                      OutlinedButton.icon(
                        onPressed: _previousStep,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.mutedWhite,
                          side: const BorderSide(color: AppColors.inputBorder),
                          minimumSize: const Size(0, 52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: const Text('Back'),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: SizedBox(
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: _nextStep,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isLastStep
                                ? const Color(0xFF16A34A)
                                : AppColors.electricBlue,
                            foregroundColor: AppColors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: Icon(
                            isLastStep
                                ? Icons.camera_alt_rounded
                                : Icons.arrow_forward_rounded,
                            size: 20,
                          ),
                          label: Text(
                            isLastStep ? 'Open Camera Guide' : 'Next Step',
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(
    FitnessTestSpec spec,
    StrengthExerciseSpec? exercise,
  ) {
    final isOneRm = spec.id == 'one_rm';
    switch (_currentStep) {
      case 0:
        return _buildAboutStep(spec, exercise, isOneRm);
      case 1:
        return _buildSetupStep(spec, exercise, isOneRm);
      case 2:
        return _buildPhoneStep(spec, exercise, isOneRm);
      case 3:
        return _buildPositionStep(spec, exercise, isOneRm);
      default:
        return _buildPerformAndSafetyStep(spec, exercise, isOneRm);
    }
  }

  Widget _buildAboutStep(
    FitnessTestSpec spec,
    StrengthExerciseSpec? exercise,
    bool isOneRm,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepCard(
          icon: spec.icon,
          eyebrow: spec.category.toUpperCase(),
          title: spec.name,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                spec.summary,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              if (spec.whyItMatters.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.inputFill,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.electricBlue.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.lightbulb_outline_rounded,
                        color: AppColors.electricBlueBright,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          spec.whyItMatters,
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
              ],
              const SizedBox(height: 14),
              Row(
                children: [
                  _MiniChip(
                    icon: Icons.straighten_rounded,
                    label: 'Measured in ${spec.unit}',
                  ),
                  const SizedBox(width: 8),
                  const _MiniChip(
                    icon: Icons.record_voice_over_outlined,
                    label: 'Voice guided',
                  ),
                ],
              ),
            ],
          ),
        ),
        if (isOneRm) ...[
          const SizedBox(height: 14),
          _StepCard(
            icon: Icons.fitness_center_rounded,
            eyebrow: 'CHOOSE ONE EXERCISE',
            title: 'Which lift are you testing?',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: FitnessKnowledgeData.strengthExercises.map((ex) {
                final selected = exercise?.id == ex.id;
                return ChoiceChip(
                  label: Text('${ex.muscleGroup} · ${ex.name}'),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedExercise = ex),
                  selectedColor: AppColors.electricBlue,
                  backgroundColor: AppColors.inputFill,
                  labelStyle: TextStyle(
                    color: selected ? AppColors.white : AppColors.mutedWhite,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 12.5,
                  ),
                  side: BorderSide(
                    color: selected
                        ? AppColors.electricBlue
                        : AppColors.inputBorder,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSetupStep(
    FitnessTestSpec spec,
    StrengthExerciseSpec? exercise,
    bool isOneRm,
  ) {
    final equipment = isOneRm && exercise != null
        ? exercise.equipment
        : spec.equipment;
    return Column(
      children: [
        _StepCard(
          icon: Icons.checklist_rounded,
          eyebrow: 'WHAT YOU NEED',
          title: 'Equipment',
          child: _CleanList(items: equipment),
        ),
        if (spec.preparation.isNotEmpty) ...[
          const SizedBox(height: 14),
          _StepCard(
            icon: Icons.directions_walk_rounded,
            eyebrow: 'BEFORE YOU START',
            title: 'Get Ready',
            child: _CleanList(items: spec.preparation),
          ),
        ],
        if (spec.equipmentSetup.isNotEmpty) ...[
          const SizedBox(height: 14),
          _StepCard(
            icon: Icons.layers_outlined,
            eyebrow: 'ARRANGE YOUR SPACE',
            title: 'Quick Setup',
            child: _CleanList(items: spec.equipmentSetup),
          ),
        ],
      ],
    );
  }

  Widget _buildPhoneStep(
    FitnessTestSpec spec,
    StrengthExerciseSpec? exercise,
    bool isOneRm,
  ) {
    final distance = isOneRm && exercise != null
        ? exercise.cameraDistance
        : spec.cameraDistance;
    final angle = isOneRm && exercise != null
        ? exercise.cameraAngle
        : spec.cameraAngle;
    final placement = isOneRm && exercise != null
        ? exercise.cameraPlacement
        : spec.cameraPlacement;

    return _StepCard(
      icon: Icons.smartphone_rounded,
      eyebrow: 'CAMERA POSITIONING',
      title: 'Where to Place Your Phone',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.inputFill,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.electricBlue.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              children: [
                if (distance.isNotEmpty)
                  _KeyValueRow(
                    icon: Icons.social_distance_rounded,
                    label: 'Distance',
                    value: distance,
                  ),
                if (distance.isNotEmpty && angle.isNotEmpty)
                  const Divider(color: AppColors.inputBorder, height: 18),
                if (angle.isNotEmpty)
                  _KeyValueRow(
                    icon: Icons.videocam_outlined,
                    label: 'Angle',
                    value: angle,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            placement,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 15,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Tip: Place your phone somewhere steady, then step into view. The camera will check your position and start automatically after a 3, 2, 1 countdown.',
            style: TextStyle(
              color: AppColors.electricBlueBright,
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPositionStep(
    FitnessTestSpec spec,
    StrengthExerciseSpec? exercise,
    bool isOneRm,
  ) {
    final startPos = isOneRm && exercise != null
        ? exercise.startingPosition
        : spec.startingPosition;
    final endPos = isOneRm && exercise != null
        ? exercise.endingPosition
        : spec.endingPosition;

    return _StepCard(
      icon: _showEndPose
          ? Icons.directions_run_rounded
          : Icons.accessibility_new_rounded,
      eyebrow: _showEndPose ? 'MOVEMENT / FINISH' : 'STARTING POSITION',
      title: _showEndPose ? 'How to Finish' : 'How to Stand & Start',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: const Center(child: Text('Start Position')),
                  selected: !_showEndPose,
                  onSelected: (_) => setState(() => _showEndPose = false),
                  selectedColor: AppColors.electricBlue,
                  backgroundColor: AppColors.inputFill,
                  labelStyle: TextStyle(
                    color: !_showEndPose ? AppColors.white : AppColors.mutedWhite,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ChoiceChip(
                  label: const Center(child: Text('Action / Finish')),
                  selected: _showEndPose,
                  onSelected: (_) => setState(() => _showEndPose = true),
                  selectedColor: AppColors.electricBlue,
                  backgroundColor: AppColors.inputFill,
                  labelStyle: TextStyle(
                    color: _showEndPose ? AppColors.white : AppColors.mutedWhite,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: Container(
              key: ValueKey<bool>(_showEndPose),
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.inputFill,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.electricBlue.withValues(alpha: 0.4),
                ),
              ),
              child: Text(
                _showEndPose ? endPos : startPos,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 15.5,
                  height: 1.45,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          if (spec.calibrationNote.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              spec.calibrationNote,
              style: const TextStyle(
                color: AppColors.mutedWhite,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPerformAndSafetyStep(
    FitnessTestSpec spec,
    StrengthExerciseSpec? exercise,
    bool isOneRm,
  ) {
    final steps = isOneRm && exercise != null ? exercise.steps : spec.steps;
    final safety = isOneRm && exercise != null
        ? exercise.safetyPrecautions
        : spec.safetyPrecautions;
    final refs = isOneRm && exercise != null
        ? exercise.references
        : spec.references;

    return Column(
      children: [
        _StepCard(
          icon: Icons.format_list_numbered_rounded,
          eyebrow: 'STEP BY STEP',
          title: 'How to Do This Test',
          child: Column(
            children: [
              for (var i = 0; i < steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 26,
                        height: 26,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.electricBlue.withValues(alpha: 0.22),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${i + 1}',
                          style: const TextStyle(
                            color: AppColors.electricBlueBright,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          steps[i],
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 14,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _StepCard(
          icon: Icons.health_and_safety_outlined,
          eyebrow: 'STAY SAFE',
          title: 'Safety Reminders',
          accentColor: const Color(0xFFFFB74D),
          child: _CleanList(items: safety, bulletColor: const Color(0xFFFFB74D)),
        ),
        const SizedBox(height: 12),
        // Technical references kept strictly separate from athlete instructions.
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
                onTap: () => setState(() => _showReferences = !_showReferences),
                borderRadius: BorderRadius.circular(14),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.menu_book_outlined,
                        color: AppColors.mutedWhite,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Reference Notes (For Coaches)',
                          style: TextStyle(
                            color: AppColors.mutedWhite,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(
                        _showReferences
                            ? Icons.expand_less_rounded
                            : Icons.expand_more_rounded,
                        color: AppColors.mutedWhite,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
              if (_showReferences) ...[
                const Divider(color: AppColors.inputBorder, height: 1),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        spec.biomechanics,
                        style: const TextStyle(
                          color: AppColors.mutedWhite,
                          fontSize: 12.5,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...refs.map(
                        (r) => Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            '• $r',
                            style: const TextStyle(
                              color: AppColors.hintWhite,
                              fontSize: 11.5,
                              height: 1.35,
                            ),
                          ),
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
    );
  }
}

class _StepProgressHeader extends StatelessWidget {
  const _StepProgressHeader({
    required this.currentStep,
    required this.labels,
    required this.onTapStep,
  });

  final int currentStep;
  final List<String> labels;
  final ValueChanged<int> onTapStep;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Step ${currentStep + 1} of ${labels.length} · ${labels[currentStep]}',
          style: const TextStyle(
            color: AppColors.electricBlueBright,
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < labels.length; i++) ...[
              Expanded(
                child: GestureDetector(
                  onTap: () => onTapStep(i),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      height: 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: i < currentStep
                            ? Colors.greenAccent
                            : i == currentStep
                            ? AppColors.electricBlueBright
                            : AppColors.inputBorder.withValues(alpha: 0.55),
                      ),
                    ),
                  ),
                ),
              ),
              if (i < labels.length - 1) const SizedBox(width: 6),
            ],
          ],
        ),
      ],
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.icon,
    required this.eyebrow,
    required this.title,
    required this.child,
    this.accentColor = AppColors.electricBlueBright,
  });

  final IconData icon;
  final String eyebrow;
  final String title;
  final Widget child;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardNavy,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accentColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      eyebrow,
                      style: TextStyle(
                        color: accentColor,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _CleanList extends StatelessWidget {
  const _CleanList({
    required this.items,
    this.bulletColor = AppColors.electricBlueBright,
  });

  final List<String> items;
  final Color bulletColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.check_circle_outline_rounded, size: 17, color: bulletColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _KeyValueRow extends StatelessWidget {
  const _KeyValueRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.electricBlueBright, size: 20),
        const SizedBox(width: 10),
        Text(
          '$label:',
          style: const TextStyle(
            color: AppColors.mutedWhite,
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _MiniChip extends StatelessWidget {
  const _MiniChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.electricBlueBright),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.mutedWhite,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
