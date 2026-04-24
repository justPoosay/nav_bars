import 'package:flutter/material.dart';
import 'package:nav_bars/l10n/app_localizations.dart';
import 'package:nav_bars/main.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nav_bars/screens/pages/notifications_screen.dart';
import 'package:nav_bars/screens/pages/password_security_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            AppLocalizations.of(context)!.account,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.security),
          title: Text(AppLocalizations.of(context)!.passwordAndSecurity),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PasswordSecurityScreen(),
              ),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.notifications_none),
          title: Text(AppLocalizations.of(context)!.notifications),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NotificationsScreen(),
              ),
            );
          },
        ),
        const Divider(height: 32),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            AppLocalizations.of(context)!.application,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.dark_mode_outlined),
          title: Text(AppLocalizations.of(context)!.darkTheme),
          trailing: Switch(
            value: Theme.of(context).brightness == Brightness.dark,
            onChanged: (val) {
              MainApp.setThemeMode(
                context,
                val ? ThemeMode.dark : ThemeMode.light,
              );
            },
          ),
        ),
        ExpansionTile(
          leading: const Icon(Icons.language),
          title: Text(AppLocalizations.of(context)!.language),
          subtitle: Text(AppLocalizations.of(context)!.languageName),
          children: [
            ListTile(
              title: const Text('Polski'),
              trailing: Localizations.localeOf(context).languageCode == 'pl'
                  ? Icon(
                      Icons.check,
                      color: Theme.of(context).colorScheme.primary,
                    )
                  : null,
              onTap: () {
                MainApp.setLocale(context, const Locale('pl'));
              },
            ),
            ListTile(
              title: const Text('English'),
              trailing: Localizations.localeOf(context).languageCode == 'en'
                  ? Icon(
                      Icons.check,
                      color: Theme.of(context).colorScheme.primary,
                    )
                  : null,
              onTap: () {
                MainApp.setLocale(context, const Locale('en'));
              },
            ),
          ],
        ),
        const Divider(height: 32),
        ListTile(
          leading: Icon(
            Icons.logout,
            color: Theme.of(context).colorScheme.error,
          ),
          title: Text(
            AppLocalizations.of(context)!.logout,
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontWeight: FontWeight.bold,
            ),
          ),
          onTap: () async {
            await FirebaseAuth.instance.signOut();
            if (context.mounted) {
              Navigator.pushReplacementNamed(context, '/login');
            }
          },
        ),
      ],
    );
  }
}

