import 'package:material_ui/material_ui.dart';

/// Specification for one of the six 1RM Strength exercises.
class StrengthExerciseSpec {
  const StrengthExerciseSpec({
    required this.id,
    required this.muscleGroup,
    required this.name,
    required this.summary,
    required this.equipment,
    required this.cameraPlacement,
    required this.startingPosition,
    required this.endingPosition,
    required this.steps,
    required this.safetyPrecautions,
    required this.references,
    this.cameraDistance = 'About 2–3 m away',
    this.cameraAngle = 'Side view at working height',
  });

  final String id;
  final String muscleGroup;
  final String name;
  final String summary;
  final List<String> equipment;
  final String cameraPlacement;
  final String startingPosition;
  final String endingPosition;
  final List<String> steps;
  final List<String> safetyPrecautions;
  final List<String> references;
  final String cameraDistance;
  final String cameraAngle;
}

/// Specification for one of the six AthletiQ Fitness Assessments.
class FitnessTestSpec {
  const FitnessTestSpec({
    required this.id,
    required this.category,
    required this.name,
    required this.shortName,
    required this.unit,
    required this.icon,
    required this.requiresCalibration,
    required this.summary,
    required this.equipment,
    required this.cameraPlacement,
    required this.startingPosition,
    required this.endingPosition,
    required this.steps,
    required this.safetyPrecautions,
    required this.biomechanics,
    required this.scoringMethod,
    required this.calibrationNote,
    required this.references,
    this.whyItMatters = '',
    this.preparation = const [],
    this.equipmentSetup = const [],
    this.cameraDistance = '',
    this.cameraAngle = '',
    this.liveStartPrompt = '',
    this.resultExplanation = '',
  });

  final String id;
  final String category;
  final String name;
  final String shortName;
  final String unit;
  final IconData icon;
  final bool requiresCalibration;
  final String summary;
  final List<String> equipment;
  final String cameraPlacement;
  final String startingPosition;
  final String endingPosition;
  final List<String> steps;
  final List<String> safetyPrecautions;
  final String biomechanics;
  final String scoringMethod;
  final String calibrationNote;
  final List<String> references;
  final String whyItMatters;
  final List<String> preparation;
  final List<String> equipmentSetup;
  final String cameraDistance;
  final String cameraAngle;
  final String liveStartPrompt;
  final String resultExplanation;
}

/// Athlete-friendly guides for all six AthletiQ Fitness Assessments.
/// Technical/scientific references are stored separately in `biomechanics` and `references`.
class FitnessKnowledgeData {
  FitnessKnowledgeData._();

  static const List<StrengthExerciseSpec> strengthExercises = [
    StrengthExerciseSpec(
      id: 'bench_press',
      muscleGroup: 'Chest',
      name: 'Bench Press',
      summary: 'Checks your chest and upper-body pushing strength.',
      equipment: [
        'Flat bench and sturdy rack',
        'Barbell with weight plates and clips',
        'A helper (spotter) standing behind the bench',
      ],
      cameraDistance: 'About 2 m away',
      cameraAngle: 'Side view at bench height',
      cameraPlacement:
          'Place the phone to the side at bench height so your shoulder, elbow, and wrist stay visible.',
      startingPosition:
          'Lie flat on your back with feet firmly on the floor. Hold the bar straight above your chest.',
      endingPosition:
          'Lower the bar slowly to your chest, then press smoothly back up until arms are straight.',
      steps: [
        'Do 5 to 10 easy warm-up reps and rest for 1 minute.',
        'Do 2 to 5 medium warm-up reps and rest for 2 minutes.',
        'Have your helper ready behind the bench.',
        'Lift a safe, challenging weight for 3 to 10 clean reps.',
        'Enter the weight lifted and clean reps to estimate your 1RM.',
      ],
      safetyPrecautions: [
        'Always have a trained helper spot you.',
        'Wrap your thumbs fully around the bar.',
        'Do not bounce the bar off your chest.',
        'Stop right away if you feel shoulder, elbow, or chest pain.',
      ],
      references: [
        'NSCA Essentials of Strength Training & Conditioning (3rd Ed.), pp. 254, 342–343, 396',
      ],
    ),
    StrengthExerciseSpec(
      id: 'biceps_curl',
      muscleGroup: 'Biceps',
      name: 'Biceps Curl',
      summary: 'Checks your front-arm pulling and lifting strength.',
      equipment: [
        'Dumbbells or a barbell with clips',
        'Flat, non-slip floor',
      ],
      cameraDistance: 'About 2 m away',
      cameraAngle: 'Side-front view at chest height',
      cameraPlacement:
          'Place the phone slightly to the side so your shoulder, elbow, wrist, and upper body are clear.',
      startingPosition:
          'Stand tall with feet hip-width apart and elbows tucked close to your sides.',
      endingPosition:
          'Curl the weight smoothly toward your shoulders without swinging your back.',
      steps: [
        'Warm up with 5 to 10 light curls.',
        'Keep your elbows close to your ribs the whole time.',
        'Lift the weight smoothly up to shoulder level.',
        'Lower slowly until your arms are straight again.',
        'Enter the weight and clean reps you finished.',
      ],
      safetyPrecautions: [
        'Pick a weight you can lift for 6 to 10 clean reps.',
        'Do not lean back or use momentum to swing the weight.',
        'Stop if your wrist, elbow, or shoulder hurts.',
      ],
      references: [
        'NSCA Essentials of Strength Training & Conditioning (3rd Ed.), p. 396',
        'Introduction to Sports Biomechanics (2nd Ed.), Figure 1.3',
      ],
    ),
    StrengthExerciseSpec(
      id: 'triceps_pushdown',
      muscleGroup: 'Triceps',
      name: 'Triceps Pushdown',
      summary: 'Checks the strength in the back of your upper arms.',
      equipment: [
        'Cable machine with bar or rope attachment',
        'Flat, non-slip floor',
      ],
      cameraDistance: 'About 2 m away',
      cameraAngle: 'Side view at chest height',
      cameraPlacement:
          'Place the phone to the side so your shoulder, elbow, wrist, and hips are visible.',
      startingPosition:
          'Stand tall facing the machine. Bend slightly forward and keep elbows tucked against your sides.',
      endingPosition:
          'Push the handle straight down until your arms are fully extended.',
      steps: [
        'Warm up with 5 to 10 light pushdowns.',
        'Keep your upper arms still beside your ribs.',
        'Push smoothly down until your arms straighten.',
        'Return slowly back to the starting bend.',
        'Enter the weight and clean reps you completed.',
      ],
      safetyPrecautions: [
        'Use a weight you can control for 6 to 10 clean reps.',
        'Do not let your elbows drift forward or flare out.',
        'Stop if you feel sharp elbow or wrist pain.',
      ],
      references: [
        'NSCA Essentials of Strength Training & Conditioning (3rd Ed.), p. 396',
      ],
    ),
    StrengthExerciseSpec(
      id: 'squat',
      muscleGroup: 'Legs',
      name: 'Back Squat',
      summary: 'Checks your lower-body leg and hip strength.',
      equipment: [
        'Squat rack with safety bars',
        'Barbell with weight plates and clips',
        'Helpers (spotters) if lifting heavy',
      ],
      cameraDistance: 'About 2.5–3 m away',
      cameraAngle: 'Side view at hip height',
      cameraPlacement:
          'Place the phone to the side so your head, back, hips, knees, and ankles stay in view.',
      startingPosition:
          'Stand upright with feet shoulder-width apart, toes slightly out, and back straight.',
      endingPosition:
          'Bend your knees and hips smoothly until thighs are near level, then stand tall again.',
      steps: [
        'Warm up with 5 to 10 easy squats and rest 1 minute.',
        'Keep your chest up, heels flat, and knees lined up with toes.',
        'Lower slowly under control, then push firmly back up.',
        'Use a safe set of 3 to 10 clean reps to estimate your 1RM.',
        'Enter the weight lifted and clean reps performed.',
      ],
      safetyPrecautions: [
        'Always set safety bars or use helpers for heavy barbell squats.',
        'Keep your lower back flat and heels planted.',
        'Stop right away if knee, hip, or lower-back pain occurs.',
      ],
      references: [
        'NSCA Essentials of Strength Training & Conditioning (3rd Ed.), pp. 254, 350–351, 396',
        'Long Term Athlete Development, p. 52',
      ],
    ),
    StrengthExerciseSpec(
      id: 'calf_raise',
      muscleGroup: 'Calf',
      name: 'Calf Raise',
      summary: 'Checks your lower-leg and ankle pushing strength.',
      equipment: [
        'Flat non-slip floor or low sturdy step',
        'Optional dumbbells or machine weight',
      ],
      cameraDistance: 'About 2–2.5 m away',
      cameraAngle: 'Side view at knee height',
      cameraPlacement:
          'Place the phone to the side so your knees, ankles, and feet are clearly visible.',
      startingPosition:
          'Stand tall with knees straight and weight balanced on both feet.',
      endingPosition:
          'Rise smoothly onto the balls of your feet, pause briefly, then lower with control.',
      steps: [
        'Do 5 to 10 easy bodyweight raises to warm up your ankles.',
        'Keep your knees straight and body upright.',
        'Lift your heels as high as feels comfortable.',
        'Lower slowly without bouncing at the bottom.',
        'Enter the weight used and clean reps performed.',
      ],
      safetyPrecautions: [
        'Choose a safe weight for 8 to 12 smooth reps.',
        'Use a stable, non-slip surface.',
        'Stop if you feel calf, heel, or Achilles pain.',
      ],
      references: [
        'NSCA Essentials of Strength Training & Conditioning (3rd Ed.), p. 396',
        'Introduction to Sports Biomechanics (2nd Ed.), p. 46',
      ],
    ),
    StrengthExerciseSpec(
      id: 'deadlift',
      muscleGroup: 'Back',
      name: 'Deadlift',
      summary: 'Checks your back, hip, and leg lifting strength.',
      equipment: [
        'Barbell with bumper plates and clips',
        'Flat, solid lifting floor',
      ],
      cameraDistance: 'About 2.5–3 m away',
      cameraAngle: 'Side view at hip height',
      cameraPlacement:
          'Place the phone to the side so your back line, hips, knees, and feet are visible.',
      startingPosition:
          'Stand with feet hip-width apart, bar close to shins, hips back, and back flat.',
      endingPosition:
          'Stand all the way up tall by straightening hips and knees together. Do not lean backward.',
      steps: [
        'Warm up with light hip-hinges and 5 easy reps.',
        'Keep the bar close to your legs and your back flat.',
        'Push smoothly through the floor to stand tall.',
        'Push your hips back and lower the bar under control.',
        'Enter the weight lifted and clean reps (3 to 8 reps works best).',
      ],
      safetyPrecautions: [
        'Never lift with a rounded lower back.',
        'Do not jerk the bar off the floor.',
        'Keep others clear of your lifting area.',
      ],
      references: [
        'NSCA Essentials of Strength Training & Conditioning (3rd Ed.), pp. 342–343, 396',
        'IAAF Introduction to Coaching',
      ],
    ),
  ];

  static const List<FitnessTestSpec> assessments = [
    FitnessTestSpec(
      id: 'vertical_jump',
      category: 'Explosive Power',
      name: 'Vertical Jump Test',
      shortName: 'Vertical Jump',
      unit: 'cm',
      icon: Icons.arrow_upward_rounded,
      requiresCalibration: true,
      summary: 'Measures how high you can jump straight up from standing.',
      whyItMatters:
          'Shows leg power and explosiveness needed for jumping, sprinting, and quick starts.',
      equipment: [
        'Your phone on a stand or leaned against a steady object',
        'A flat, non-slip floor with plenty of ceiling height',
        'Good lighting so your whole body is easy to see',
      ],
      preparation: [
        'Warm up for 3 to 5 minutes with light jogs, squats, and hops.',
        'Wear your regular training shoes.',
        'Clear the area around you so you can land safely.',
      ],
      equipmentSetup: [
        'Place your phone upright on a steady surface at waist height.',
        'Leave about 2.5 to 3.5 m of clear floor between you and the phone.',
        'Check that the floor and space above your head fit inside the screen.',
      ],
      cameraDistance: 'About 2.5–3.5 m away',
      cameraAngle: 'Upright, waist height, facing your full body',
      cameraPlacement:
          'Stand your phone upright about 2.5 to 3.5 m away so your whole body from head to both feet stays inside the screen.',
      startingPosition:
          'Stand tall with both feet flat, legs straight, and look forward.',
      endingPosition:
          'Jump straight up as high as you can, land softly on both feet, and stand still.',
      liveStartPrompt:
          'Stand still for one second, then jump straight up and land softly.',
      steps: [
        'Set your phone upright about 3 m away and step into view.',
        'Stand tall and still with both feet visible.',
        'Listen for the 3, 2, 1, Go countdown.',
        'Jump straight up as high as you can and land softly on both feet.',
        'Stand still for a second, then tap Finish to see your height.',
      ],
      safetyPrecautions: [
        'Make sure the floor is dry and non-slip.',
        'Check there is enough ceiling space overhead.',
        'Bend your knees softly when you land to protect your joints.',
        'Do not jump if you feel knee, ankle, or back pain.',
      ],
      resultExplanation:
          'This shows your estimated jump height based on how long both feet were in the air. Higher numbers mean more leg power.',
      biomechanics:
          'Countermovement jump height estimated from flight time: height_cm = (9.81 × t² / 8) × 100. Requires comparable takeoff/landing knee posture and continuous visibility of both ankles and feet.',
      scoringMethod: 'Jump height in centimetres (cm) estimated from flight time.',
      calibrationNote:
          'Keep both feet inside the frame from takeoff through landing for an accurate reading.',
      references: [
        'NSCA Essentials of Strength Training & Conditioning (3rd Ed.), p. 256 (Fig. 12.1)',
        'Introduction to Sports Biomechanics (2nd Ed.), pp. 46, 124–129',
      ],
    ),
    FitnessTestSpec(
      id: 'one_rm',
      category: 'Strength',
      name: 'One Repetition Maximum (1RM)',
      shortName: '1RM Strength',
      unit: 'kg',
      icon: Icons.fitness_center_rounded,
      requiresCalibration: false,
      summary: 'Estimates the heaviest weight you could lift once with good form.',
      whyItMatters:
          'Helps you pick safe, effective weights for strength training without risking a risky max attempt.',
      equipment: [
        'Weights and equipment for your chosen exercise',
        'A flat, non-slip floor or bench',
        'A helper (spotter) for heavy barbell lifts',
      ],
      preparation: [
        'Pick one of the 6 exercises below.',
        'Warm up well with light weights before your work set.',
        'Choose a safe weight you can lift cleanly for 3 to 10 reps.',
      ],
      equipmentSetup: [
        'Secure weight plates with collars or clips.',
        'Set safety bars at the right height for squats or bench press.',
        'Place your phone to the side so your working joints are clear.',
      ],
      cameraDistance: 'About 2–3 m away',
      cameraAngle: 'Side view showing the working joints',
      cameraPlacement:
          'Place your phone to the side so the camera can check your form during your set.',
      startingPosition:
          'Stand or lie in a balanced, comfortable starting posture with a straight back.',
      endingPosition:
          'Finish each rep smoothly with full control before entering your weight and reps.',
      liveStartPrompt:
          'Perform your clean reps with steady control, then enter your weight and reps.',
      steps: [
        'Choose your exercise and warm up lightly.',
        'Place your phone to the side so your form is visible.',
        'Complete one safe set of 3 to 10 clean repetitions.',
        'Enter the exact weight lifted (kg) and clean reps completed.',
        'Tap Calculate to see your estimated 1RM.',
      ],
      safetyPrecautions: [
        'Always use a spotter for heavy barbell lifts.',
        'Only count reps done with good, controlled form.',
        'Stop immediately if you feel sharp joint or muscle pain.',
        'Remember: the camera checks posture—it cannot measure weight.',
      ],
      resultExplanation:
          'This estimates the most weight you could safely lift once based on the weight and reps you entered.',
      biomechanics:
          'Estimated using the Epley formula: 1RM = Weight × (1 + Reps / 30). Most accurate for 1–10 clean repetitions.',
      scoringMethod: 'Estimated maximum lift in kilograms (kg).',
      calibrationNote:
          'Enter the actual weight lifted (kg) and clean repetitions performed.',
      references: [
        'NSCA Essentials of Strength Training & Conditioning (3rd Ed.), pp. 254, 396',
      ],
    ),
    FitnessTestSpec(
      id: 'sit_and_reach',
      category: 'Flexibility',
      name: 'Sit and Reach Test',
      shortName: 'Sit and Reach',
      unit: 'cm',
      icon: Icons.accessibility_new_rounded,
      requiresCalibration: true,
      summary: 'Checks how flexible your lower back and back of your thighs are.',
      whyItMatters:
          'Good flexibility helps you move smoothly, run faster, and lower the risk of tight-muscle strains.',
      equipment: [
        'A floor measuring tape or Sit-and-Reach box',
        'A soft mat or flat floor',
        'A piece of tape marking the 38 cm heel line (if using floor tape)',
      ],
      preparation: [
        'Warm up gently for 3 to 5 minutes with light leg swings or walking.',
        'Take off your shoes.',
        'Do not bounce while stretching.',
      ],
      equipmentSetup: [
        'Tape the measuring stick flat on the floor with a cross-line at 38 cm.',
        'Place your phone on the floor to your side.',
        'Make sure your legs, back, and hands fit clearly in the screen.',
      ],
      cameraDistance: 'About 2 m away',
      cameraAngle: 'Side view at floor height',
      cameraPlacement:
          'Place your phone low and to the side so your straight legs, back, and reaching hands stay visible.',
      startingPosition:
          'Sit tall on the floor with legs straight, knees flat, and heels on the 38 cm line.',
      endingPosition:
          'Breathe out slowly and reach both hands forward side-by-side without bending your knees.',
      liveStartPrompt:
          'Sit tall, keep both knees straight, breathe out, and reach slowly forward.',
      steps: [
        'Sit barefoot with legs straight and heels at the 38 cm line.',
        'Keep your knees flat on the floor.',
        'Put one hand beside the other and breathe out.',
        'Reach forward smoothly and hold for a moment.',
        'Read your distance on the scale and enter it to save.',
      ],
      safetyPrecautions: [
        'Never bounce or jerk forward.',
        'Keep knees straight, but do not force painful pressure.',
        'Stop immediately if your lower back or hamstring feels sharp pain.',
      ],
      resultExplanation:
          'Shows how far you reached along the tape. On the standard scale, 38 cm lines up with your heels.',
      biomechanics:
          'Evaluates combined hamstring extensibility and lumbar-thoracic flexion relative to the NSCA 38 cm (15 in) heel-line reference.',
      scoringMethod: 'Reach reading in centimetres (cm), where 38 cm equals the heel line.',
      calibrationNote:
          'Enter the reading from your measuring tape or Sit-and-Reach box.',
      references: [
        'NSCA Essentials of Strength Training & Conditioning (3rd Ed.), p. 267 (Fig. 12.10)',
      ],
    ),
    FitnessTestSpec(
      id: 'ruler_drop',
      category: 'Reaction Time',
      name: 'Ruler Drop Test',
      shortName: 'Ruler Drop',
      unit: 'ms',
      icon: Icons.bolt_rounded,
      requiresCalibration: true,
      summary: 'Checks how quickly your hand reacts when you see a ruler drop.',
      whyItMatters:
          'Fast reactions help you start quickly, catch faster, and respond to unexpected moves in sport.',
      equipment: [
        'A 30 cm or 50 cm plastic or wooden ruler',
        'A partner to drop the ruler unpredictably',
        'A chair or table to rest your forearm on',
      ],
      preparation: [
        'Find a bright spot with a plain wall behind your hand.',
        'Rest your forearm comfortably so only your hand moves.',
        'Ask your partner not to give a countdown before dropping.',
      ],
      equipmentSetup: [
        'Your partner holds the top of the ruler with 0 cm facing down.',
        'Open your thumb and index finger right beside the 0 cm mark.',
        'Place your phone close to the side so both your hand and ruler are visible.',
      ],
      cameraDistance: 'About 0.8–1.2 m away',
      cameraAngle: 'Close side view facing your hand',
      cameraPlacement:
          'Place your phone close to the side so your catching hand and the full falling ruler stay inside the frame.',
      startingPosition:
          'Forearm rested steady, fingers open beside the 0 cm end without touching the ruler.',
      endingPosition:
          'Pinch the ruler as fast as you can the moment it starts to drop.',
      liveStartPrompt:
          'Keep your hand steady beside zero. Catch the ruler as soon as it drops.',
      steps: [
        'Place your thumb and finger just beside the 0 cm mark.',
        'Keep your eyes focused on the bottom of the ruler.',
        'Your partner drops the ruler without warning.',
        'Catch it as fast as possible with your fingers.',
        'Tap Analyze to time the clip, or enter the cm mark where you caught it.',
      ],
      safetyPrecautions: [
        'Use a lightweight ruler without sharp edges.',
        'Keep the area under the ruler clear.',
      ],
      resultExplanation:
          'Shows your estimated reaction time in milliseconds (ms). Lower numbers mean faster reactions.',
      biomechanics:
          'Calculated via free-fall kinematics t = √(2d / g) or frame-to-frame OpenCV motion timing between release and catch.',
      scoringMethod: 'Reaction time in milliseconds (ms). Lower is faster.',
      calibrationNote:
          'Use a plain background for automatic video timing, or enter the exact cm mark where your fingers caught the ruler.',
      references: [
        'Standard Ruler Drop reaction-time protocol (free-fall kinematics)',
        'Introduction to Sports Biomechanics (2nd Ed.), p. 129',
      ],
    ),
    FitnessTestSpec(
      id: 'y_balance',
      category: 'Balance',
      name: 'Y-Balance Test',
      shortName: 'Y-Balance',
      unit: '% LL',
      icon: Icons.balance_rounded,
      requiresCalibration: true,
      summary: 'Checks your balance and control while standing on one leg.',
      whyItMatters:
          'Strong single-leg balance helps protect your knees and ankles and improves agility.',
      equipment: [
        '3 strips of floor tape laid out in a Y shape',
        'A measuring tape to measure reach distance and leg length',
        'A flat, non-slip floor',
      ],
      preparation: [
        'Measure your leg length from the front of your hip bone to your inner ankle bone (cm).',
        'Take 1 or 2 gentle practice reaches in each direction.',
        'Keep your hands on your hips the whole time.',
      ],
      equipmentSetup: [
        'Stick 1 tape straight forward and 2 tapes diagonally behind you (forming a Y).',
        'Stand your phone slightly ahead and to the side.',
        'Check that your hips, legs, and feet fit in the camera view.',
      ],
      cameraDistance: 'About 2–3 m away',
      cameraAngle: 'Front-diagonal view showing legs and floor',
      cameraPlacement:
          'Place your phone ahead and slightly to the side so both hips, knees, and ankles stay visible.',
      startingPosition:
          'Stand steady on one foot at the center of the Y with hands on your hips.',
      endingPosition:
          'Lightly tap forward, back-left, and back-right without losing balance, then return to center.',
      liveStartPrompt:
          'Balance steady on one leg, keep your hips level, and reach in all three directions.',
      steps: [
        'Balance on one foot at the center with hands on your hips.',
        'Keep your standing heel flat on the floor.',
        'Reach forward smoothly, tap lightly, and return.',
        'Repeat to the back-inside and back-outside lines.',
        'Enter your three reach distances (cm) and leg length (cm).',
      ],
      safetyPrecautions: [
        'Test on a flat, clear, non-slip surface.',
        'Do not put your weight on your reaching foot.',
        'Stop if you feel dizzy or feel ankle, knee, or hip pain.',
      ],
      resultExplanation:
          'Shows your combined reach compared to your leg length (% LL). Higher scores show stronger balance and control.',
      biomechanics:
          'Composite Score (% LL) = ((Anterior + Posteromedial + Posterolateral) ÷ (3 × Limb Length)) × 100. Live BlazePose monitors pelvic tilt and knee alignment.',
      scoringMethod: 'Composite balance score as a percentage of leg length (% LL).',
      calibrationNote:
          'Enter your three measured reach distances (cm) and leg length (cm).',
      references: [
        'Standard Y-Balance / Star Excursion protocol',
        'Introduction to Sports Biomechanics (2nd Ed.), pp. 124–129',
      ],
    ),
    FitnessTestSpec(
      id: 'wall_toss',
      category: 'Coordination',
      name: 'Alternate-Hand Wall Toss Test',
      shortName: 'Wall Toss',
      unit: 'catches',
      icon: Icons.sports_baseball_outlined,
      requiresCalibration: false,
      summary: 'Checks your hand-eye coordination using a ball and a wall.',
      whyItMatters:
          'Builds quick eyes, smooth hands, and better timing for catching and ball sports.',
      equipment: [
        'A tennis ball or soft ball that stands out against the wall',
        'A flat, clear wall',
        'A floor line taped 2 m from the wall',
      ],
      preparation: [
        'Clear breakable items away from the wall.',
        'Measure and mark a standing line 2 m from the wall.',
        'Take a few practice throws and catches first.',
      ],
      equipmentSetup: [
        'Place your phone to the side so both your hands and the wall area are visible.',
        'Stand just behind the 2 m line facing the wall.',
      ],
      cameraDistance: 'About 2–2.5 m away',
      cameraAngle: 'Side view showing hands and wall space',
      cameraPlacement:
          'Place your phone off to the side so both of your hands stay visible inside the screen.',
      startingPosition:
          'Stand behind the 2 m line facing the wall with the ball in one hand.',
      endingPosition:
          'Throw underarm with one hand and catch with the other hand for 30 seconds.',
      liveStartPrompt:
          'Start throwing underarm and catching with opposite hands for 30 seconds.',
      steps: [
        'Stand behind the 2 m line facing the wall.',
        'Wait for the 3, 2, 1, Go countdown.',
        'Throw underarm with one hand and catch with the opposite hand.',
        'Throw right back with the catching hand and keep alternating.',
        'Count only clean catches until the 30-second timer ends.',
      ],
      safetyPrecautions: [
        'Use a soft ball or tennis ball away from windows and fragile items.',
        'Stay behind the 2 m line on a non-slip floor.',
        'Stop if your shoulder or wrist feels sore.',
      ],
      resultExplanation:
          'Shows how many clean alternating catches you made in 30 seconds. Higher numbers mean stronger hand-eye timing.',
      biomechanics:
          'Assesses visuomotor timing and alternating bilateral upper-limb coordination over a 30-second standardized window.',
      scoringMethod: 'Total clean alternating catches in 30 seconds.',
      calibrationNote:
          'Keep both hands visible and count only clean opposite-hand catches.',
      references: [
        'Standard Alternate-Hand Wall Toss protocol',
      ],
    ),
  ];

  static FitnessTestSpec byId(String id) =>
      assessments.firstWhere((e) => e.id == id);

  static StrengthExerciseSpec exerciseById(String id) =>
      strengthExercises.firstWhere((e) => e.id == id);
}
