import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/app_settings.dart';

class LegalDocumentScreen extends StatelessWidget {
  const LegalDocumentScreen({super.key, required this.title, required this.sections});

  final String title;
  final List<({String heading, String body})> sections;

  @override
  Widget build(BuildContext context) {
    final dark = AppSettings.isDark;
    final background = dark ? const Color(0xFF101814) : const Color(0xFFFFF5E2);
    final textColor = dark ? const Color(0xFFE7EFE9) : const Color(0xFF263B2E);
    final accent = dark ? const Color(0xFF9BD0AF) : const Color(0xFF07502D);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: background,
        foregroundColor: accent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text('Amal Billah • Last updated: 29 November 2026',
              style: TextStyle(color: accent, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          for (final section in sections) ...[
            Text(section.heading,
                style: TextStyle(color: accent, fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(section.body,
                style: TextStyle(color: textColor, height: 1.55, fontSize: 14)),
            const SizedBox(height: 18),
          ],
          if (title.toLowerCase().contains('privacy'))
            TextButton.icon(
              onPressed: () async {
                final uri = Uri.parse(
                  'https://108shaik108-bit.github.io/Quarn_App/privacy-policy.html',
                );
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              },
              icon: const Icon(Icons.open_in_new),
              label: const Text('View Online Privacy Policy'),
            ),
          SelectableText('Contact: 108shaik@gmail.com',
              style: TextStyle(color: accent, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class AppLegalContent {
  static const privacy = <({String heading, String body})>[
    (heading: 'Overview', body: 'Amal Billah does not provide user accounts or a developer-operated cloud profile. Information needed for personal app features is designed to be stored locally on your device.'),
    (heading: 'Information stored on your device', body: 'Depending on the features you use, the app may store your display name, Quran ayah bookmarks, ayahs visited, reading streak and last-read position, selected translation language, appearance preference, prayer city and GPS coordinates, Adhan and prayer-reminder preferences, reminder times, and a local history of notifications you open. The developer does not operate an account or cloud-sync service for this information.'),
    (heading: 'Location and city lookup', body: 'If you choose GPS, the app requests device location permission and uses coordinates to calculate prayer times and Qibla direction. You can select a city manually instead; location is not required to read the Quran. The selected city and coordinates are saved locally to remember your location and support prayer calculations and optional alarms. To display a readable city name, the app may use the device platform geocoding service, which may process coordinates under its provider’s own terms and privacy practices. The app developer does not operate that service. You can deny or revoke location permission in device settings.'),
    (heading: 'Notifications, alarms and audio', body: 'The app supports Daily Quran and Daily Ayah reminders, optional prayer-time notifications, and optional ringing Adhan alarms. Daily reminders are enabled by default in app settings; delivery depends on notification permission and device settings. Prayer-time notifications and Ring Adhan are optional and off by default. Enabling these features may require notification and, on supported Android devices, exact-alarm permission. Schedules are created on your device. Included Adhan audio is used for previews or alarms. Microphone access is not required.'),
    (heading: 'Sharing', body: 'If you choose to share an ayah or ayah card, the selected content is passed to the operating-system sharing interface and the app or service you choose. The receiving service’s privacy practices then apply. Sharing is initiated by you.'),
    (heading: 'Third-party services and data transmission', body: 'The current app version does not provide developer-operated accounts, advertising, analytics, crash-reporting or cloud-sync services. The developer does not intentionally send locally stored profile, bookmark, reading-progress, preference or saved-location information to a developer-operated server. The app uses operating-system and Flutter package services for location, geocoding, compass, audio, alarms, notifications, local storage and sharing. Those services are governed by their providers’ terms and privacy practices. This policy must be updated if network-connected features or additional third-party SDKs are introduced.'),
    (heading: 'Retention and deletion', body: 'Information stored by the app remains on your device until you use Clear My Local Data, clear app storage in device settings, or uninstall the app. Clear My Local Data removes saved app preferences and locally stored profile, bookmark, reading-progress and location information, and cancels scheduled Adhan alarms.'),
    (heading: 'Children and security', body: 'Amal Billah is a general-purpose Quran and Islamic companion app. The current version does not knowingly collect children’s personal information through a developer-operated account or server. Locally stored information is subject to your device and operating-system security. Keep your device updated and protected.'),
    (heading: 'Changes', body: 'This policy may change as app features and data practices change. The public policy page should be updated whenever those practices change.'),
  ];

  static const terms = <({String heading, String body})>[
    (heading: 'Purpose', body: 'Amal Billah is an informational Quran and Islamic-practice companion. It is not a substitute for qualified religious scholarship, professional advice, or authoritative local guidance.'),
    (heading: 'Quran text and translations', body: 'We aim to present Quran text and translations carefully. Translation wording may differ between translators and editions. Consult trusted scholars and recognized sources where interpretation or religious rulings matter. Please report apparent content errors.'),
    (heading: 'Prayer times', body: 'Prayer times are calculated from your selected location and calculation settings. They may differ from local mosque timetables because of calculation methods, settings, rounding, altitude, location accuracy, or local practice. Verify important prayer times with a trusted local mosque or authority.'),
    (heading: 'Qibla direction', body: 'Qibla direction depends on accurate location and device compass sensors. Magnetic interference and sensor calibration can affect readings. Treat the displayed direction as a guide and verify it when necessary.'),
    (heading: 'Adhan alarms', body: 'Adhan alarms are optional and disabled by default. Delivery and sound depend on permissions, battery settings, operating-system restrictions, and device hardware. We cannot guarantee an alarm will always trigger at the exact time or in every condition.'),
    (heading: 'Acceptable use and availability', body: 'Use the app for lawful personal purposes. Do not misuse or disrupt it or infringe others’ rights. Features may change or be discontinued. We aim for reliable service but do not guarantee uninterrupted or error-free operation.'),
    (heading: 'Disclaimer', body: 'The app is provided on an “as is” and “as available” basis to the extent permitted by law. Nothing in these terms excludes rights or liabilities that cannot legally be excluded.'),
  ];
}
