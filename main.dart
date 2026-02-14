import 'package:flutter/material.dart';

void main() {
  runApp(const ArchitecturalRedraftApp());
}

class ArchitecturalRedraftApp extends StatelessWidget {
  const ArchitecturalRedraftApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0A1F44),
      brightness: Brightness.dark,
    );

    return MaterialApp(
      title: 'Council-Approved Redraft Studio',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFF071327),
        textTheme: ThemeData.dark(useMaterial3: true).textTheme.apply(
              bodyColor: Colors.white70,
              displayColor: Colors.white,
            ),
      ),
      home: const WorkspaceDashboard(),
    );
  }
}

class WorkspaceDashboard extends StatelessWidget {
  const WorkspaceDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Council-Approved Redraft Studio'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.info_outline),
            tooltip: 'View standards reference',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.upload_file),
            tooltip: 'Start new intake batch',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(
                title: 'Professional Drafting Workflow',
                subtitle:
                    'Manual tracing, layer discipline, and QC before every DWG export.',
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 1100;
                  return Flex(
                    direction: isWide ? Axis.horizontal : Axis.vertical,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: isWide ? 3 : 0,
                        child: Column(
                          children: const [
                            IntakePanel(),
                            SizedBox(height: 16),
                            DraftingPanel(),
                          ],
                        ),
                      ),
                      SizedBox(width: isWide ? 16 : 0, height: isWide ? 0 : 16),
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: const [
                            AnnotationPanel(),
                            SizedBox(height: 16),
                            LayerPanel(),
                            SizedBox(height: 16),
                            AssurancePanel(),
                            SizedBox(height: 16),
                            QCPanel(),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
              const DeliverablePanel(),
              const SizedBox(height: 24),
              const CollaborationPanel(),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}

class IntakePanel extends StatelessWidget {
  const IntakePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      title: 'File Intake & Calibration',
      subtitle: 'Uploads with accurate scale definition and audit logging.',
      children: [
        const Text(
          'Accepts raster or PDF council sheets. Preserve resolution, report colour profiles, and capture metadata for any linked reference.',
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.photo),
              label: const Text('Upload Raster'),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Upload PDF'),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.linear_scale),
              label: const Text('Define Known Dimension'),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.straighten),
              label: const Text('Set Scale & Snap Grid'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const BuildStatusRow(
          status: 'Scale Verified',
          detail: '1:100 lock applied via two reference points',
        ),
        const Divider(),
        Wrap(
          spacing: 12,
          children: const [
            InfoChip(label: 'Snap Lock', value: 'Ortho / Grid'),
            InfoChip(label: 'Calibration', value: 'Metric / Imperial'),
            InfoChip(label: 'Integrity', value: 'Checksum logged'),
          ],
        ),
      ],
    );
  }
}

class DraftingPanel extends StatelessWidget {
  const DraftingPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      title: 'Drafting Workspace',
      subtitle: 'Manual vector tracing with AutoCAD-compatible export.',
      children: [
        const Text(
          'Source image is strictly for reference. No auto-trace; every vertex, line, and arc is placed by the technician.',
        ),
        const SizedBox(height: 12),
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF11263E), Color(0xFF040B16)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Text(
                    'AutoCAD-Compatible Drafting Canvas',
                    style: TextStyle(color: Colors.white54),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.crop_free, size: 16, color: Colors.greenAccent),
                      SizedBox(width: 4),
                      Text('Overlay ON'),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.square_foot, size: 16),
                      SizedBox(width: 4),
                      Text('Grid 5mm / 1:100'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            OutlinedButton(
              onPressed: () {},
              child: const Text('Snap'),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Ortho'),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Grid'),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Measure'),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Overlay Mode'),
            ),
          ],
        ),
      ],
    );
  }
}

class AnnotationPanel extends StatelessWidget {
  const AnnotationPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      title: 'Annotation Transfer',
      subtitle: 'Maintain text, dimensions, and symbols with standards enforcement.',
      children: [
        ListTile(
          leading: const Icon(Icons.straighten),
          title: const Text('Dimension Tools'),
          subtitle: const Text('Style check + consistency validation before placement'),
          trailing: const StatusBadge(label: 'Auto-check', status: true),
        ),
        ListTile(
          leading: const Icon(Icons.text_fields),
          title: const Text('Text Style Lock'),
          subtitle: const Text('Enforce approved typographic scale and font family'),
          trailing: const StatusBadge(label: 'Locked', status: true),
        ),
        ListTile(
          leading: const Icon(Icons.label),
          title: const Text('Keynote Tags & Symbols'),
          subtitle: const Text('Pick from verified symbol library with tags that sync to schedules'),
          trailing: const StatusBadge(label: 'Library', status: true),
        ),
      ],
    );
  }
}

class LayerPanel extends StatelessWidget {
  const LayerPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final presetLayers = [
      LayerPreset(
        name: 'AIA - Walls',
        color: Colors.blueAccent,
        linetype: 'Continuous',
        lineweight: '0.40',
      ),
      LayerPreset(
        name: 'BS/ISO - Structure',
        color: Colors.cyanAccent,
        linetype: 'Dash',
        lineweight: '0.25',
      ),
      LayerPreset(
        name: 'Annotations',
        color: Colors.orangeAccent,
        linetype: 'Continuous',
        lineweight: '0.18',
      ),
    ];

    return PanelCard(
      title: 'Layer Management',
      subtitle: 'Layer standards compliance with lock/freeze/isolate controls.',
      children: [
        const Text(
            'Select an architectural convention for the current sheet and the system enforces color, linetype, and lineweight. Prevent stray geometry on incorrect layers.'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          children: [
            ElevatedButton(onPressed: () {}, child: const Text('AIA Standard')),
            ElevatedButton(onPressed: () {}, child: const Text('BS/ISO Standard')),
            OutlinedButton(onPressed: () {}, child: const Text('Custom Presets')),
          ],
        ),
        const SizedBox(height: 12),
        Column(
          children: presetLayers
              .map((layer) => ListTile(
                    leading: CircleAvatar(
                      backgroundColor: layer.color,
                      radius: 9,
                    ),
                    title: Text(layer.name),
                    subtitle: Text(
                      'Linetype ${layer.linetype} • Lineweight ${layer.lineweight}',
                    ),
                    trailing: const Icon(Icons.lock_outline),
                  ))
              .toList(),
        ),
        const Divider(),
        Row(
          children: const [
            Icon(Icons.visibility, size: 18),
            SizedBox(width: 6),
            Text('Lock / Freeze / Isolate'),
          ],
        ),
      ],
    );
  }
}

class AssurancePanel extends StatelessWidget {
  const AssurancePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      title: 'Accuracy Assurance Tools',
      subtitle: 'Spot every deviation before export.',
      children: [
        const StatusListTile(
          label: 'Overlay Comparison',
          detail: 'Highlight geometry vs original; deviations flagged at 0.5mm',
        ),
        const StatusListTile(
          label: 'Dimension Consistency',
          detail: 'Compare repeated callouts and flag mismatched tolerances',
        ),
        const StatusListTile(
          label: 'Scale Verification',
          detail: 'Warn when inked scale differs from defined calibration (1:100 expected)',
        ),
      ],
    );
  }
}

class QCPanel extends StatelessWidget {
  const QCPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      title: 'QC Checklist Dashboard',
      subtitle: 'Safety gates before DWG export.',
      children: [
        const QCStep(
          step: 'Purge unused layers/styles',
          status: QCStatus.passed,
        ),
        const QCStep(
          step: 'Remove stray objects',
          status: QCStatus.passed,
        ),
        const QCStep(
          step: 'Audit DWG integrity',
          status: QCStatus.warning,
        ),
        const QCStep(
          step: 'Detect proxy objects',
          status: QCStatus.passed,
        ),
        const QCStep(
          step: 'Verify annotation styles',
          status: QCStatus.passed,
        ),
      ],
    );
  }
}

class DeliverablePanel extends StatelessWidget {
  const DeliverablePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      title: 'Deliverable Pipeline',
      subtitle: 'Each sheet exits as production-ready DWG.',
      children: [
        const InfoRow(
          label: 'Model Space',
          detail: 'Properly layered, no orphaned geometry.',
        ),
        const InfoRow(
          label: 'Paper Space Layouts',
          detail: 'Template-driven title block placeholders and viewports.',
        ),
        const InfoRow(
          label: 'Export Log',
          detail: 'Layer compliance · Dimension styles · Purge results · File integrity',
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.download_done),
          label: const Text('Export Clean DWG'),
        ),
      ],
    );
  }
}

class CollaborationPanel extends StatelessWidget {
  const CollaborationPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      title: 'Collaboration & Clarification',
      subtitle: 'Flags, comments, and revision tracking.',
      children: [
        ListTile(
          leading: const Icon(Icons.flag),
          title: const Text('Flag for Clarification'),
          subtitle:
              const Text('Marker for unreadable or council-ambiguous geometry requests.'),
          trailing: ElevatedButton(
            onPressed: () {},
            child: const Text('Place Flag'),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.mode_comment),
          title: const Text('Comment Markers'),
          subtitle: const Text('Attach notes at precise coordinates for teammates.'),
        ),
        ListTile(
          leading: const Icon(Icons.history),
          title: const Text('Revision Tracking'),
          subtitle: const Text('Audit-ready change log with technician name and timestamp.'),
        ),
      ],
    );
  }
}

class PanelCard extends StatelessWidget {
  const PanelCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F1C2F),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class InfoChip extends StatelessWidget {
  const InfoChip({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: Colors.white10,
      label: Text(
        '$label: $value',
        style: const TextStyle(color: Colors.white70),
      ),
    );
  }
}

class BuildStatusRow extends StatelessWidget {
  const BuildStatusRow({
    super.key,
    required this.status,
    required this.detail,
  });

  final String status;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.check_circle, color: Colors.greenAccent),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            '$status — $detail',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.label, required this.status});

  final String label;
  final bool status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: status ? Colors.greenAccent : Colors.redAccent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.black),
      ),
    );
  }
}

class StatusListTile extends StatelessWidget {
  const StatusListTile({
    super.key,
    required this.label,
    required this.detail,
  });

  final String label;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.check_box_outline_blank),
      title: Text(label),
      subtitle: Text(detail),
      dense: true,
    );
  }
}

class QCStep extends StatelessWidget {
  const QCStep({super.key, required this.step, required this.status});

  final String step;
  final QCStatus status;

  @override
  Widget build(BuildContext context) {
    final statusIcon = switch (status) {
      QCStatus.passed => const Icon(Icons.check, color: Colors.greenAccent),
      QCStatus.warning => const Icon(Icons.warning, color: Colors.amber),
      QCStatus.failed => const Icon(Icons.close, color: Colors.redAccent),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          statusIcon,
          const SizedBox(width: 8),
          Expanded(child: Text(step)),
        ],
      ),
    );
  }
}

enum QCStatus { passed, warning, failed }

class LayerPreset {
  const LayerPreset({
    required this.name,
    required this.color,
    required this.linetype,
    required this.lineweight,
  });

  final String name;
  final Color color;
  final String linetype;
  final String lineweight;
}

class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.label, required this.detail});

  final String label;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(detail),
          ),
        ],
      ),
    );
  }
}
