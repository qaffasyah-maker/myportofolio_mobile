import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    Widget section(String label, String value) => Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: textTheme.titleMedium),
          const SizedBox(height: 4),
          SelectableText(value),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(experience.company)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(experience.position, style: textTheme.headlineSmall),
            const SizedBox(height: 16),
            section('Company', experience.company),
            section('Position', experience.position),
            section('Start Date', experience.startDate),
            section('End Date', experience.endDate ?? 'Present'),
            section(
              'Description',
              experience.description.isEmpty ? '-' : experience.description,
            ),
          ],
        ),
      ),
    );
  }
}
