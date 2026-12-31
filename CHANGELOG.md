# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [132297c] - 2026-12-31 15:58:00 IST

- **Progression**: `5159db5` --> `1fbfb92` --> `132297c`
- **Old Commit Hash**: `5159db5`
- **New Commit Hash**: `132297c`
- **Timestamp (IST)**: `2026-12-31 15:58:00 IST`
- **Commit Message**: `customer Management`

### Progression Summary
Added `Source-Code/lib/screens/customer_management_screen.dart` with three tabs: Today's, Completed, and Pending.
Included a live search bar filtering by customer name, vehicle, plate number, or service type.
Added styled customer service cards with status badges, contact details, vehicle info, and schedule times.

### Keylogger Report
The staged change matches the user's request to create a customer management page for today's bookings, completed services, and pending services.
Committed as `132297c` with commit message `customer Management`.
The latest log file in `setup/keylogger/Windows/logs/` is `2026-12-31__15-00-09.log`.

---

## [5159db5] - 2026-12-31 15:52:30 IST

- **Progression**: `e430999` --> `2513c4b` --> `5159db5`
- **Old Commit Hash**: `e430999`
- **New Commit Hash**: `5159db5`
- **Timestamp (IST)**: `2026-12-31 15:52:30 IST`
- **Commit Message**: `Dashboard`

### Progression Summary
Updated `Source-Code/lib/screens/dashboard_screen.dart` into the AutoGarage Manager dashboard.
Added a summary banner highlighting today's bookings and pending services.
Added a 2x2 metric grid displaying Total Vehicles, Today's Bookings, Completed Services, and Pending Services.

### Keylogger Report
The staged change matches the user's request to create a dashboard showing total vehicles, today's bookings, completed services, and pending services.
Committed as `5159db5` with commit message `Dashboard`.
The latest log file in `setup/keylogger/Windows/logs/` is `2026-12-31__15-00-09.log`.

---

## [e430999] - 2026-12-31 15:50:00 IST

- **Progression**: `1e574a8` --> `eee7903` --> `e430999`
- **Old Commit Hash**: `1e574a8`
- **New Commit Hash**: `e430999`
- **Timestamp (IST)**: `2026-12-31 15:50:00 IST`
- **Commit Message**: `navigation`

### Progression Summary
Added `Source-Code/lib/routes/app_routes.dart` with named routes connecting Home, Login, Register, Dashboard, and Settings.
Added `Source-Code/lib/screens/settings_screen.dart` with preference toggles and a logout action returning to Home.
Updated `Source-Code/lib/app.dart` to use `AppRoutes.home` and `AppRoutes.buildRoutes()`.

### Keylogger Report
The staged changes match the user's request to create navigation between Home, Login, Register, Dashboard, and Settings screens.
Committed as `e430999` with commit message `navigation`.
The latest log file in `setup/keylogger/Windows/logs/` is `2026-12-31__15-00-09.log`.

---

## [1e574a8] - 2026-12-31 15:41:20 IST

- **Progression**: `458a882` --> `86370c9` --> `1e574a8`
- **Old Commit Hash**: `458a882`
- **New Commit Hash**: `1e574a8`
- **Timestamp (IST)**: `2026-12-31 15:41:20 IST`
- **Commit Message**: `register screen`

### Progression Summary
Added `Source-Code/lib/screens/register_screen.dart` styled with the AutoGarage Manager theme tokens.
Included validated fields for full name, email, mobile number, password, and confirm password with show/hide toggles.
Added a full-width Register `FilledButton` and an optional bottom Login link callback.

### Keylogger Report
The staged change matches the user's request to create a registration page with name, email, mobile number, password, and confirm password.
Committed as `1e574a8` with commit message `register screen`.
The latest log file in `setup/keylogger/Windows/logs/` is `2026-12-31__15-00-09.log`.

---

## [458a882] - 2026-12-31 15:36:00 IST

- **Progression**: `7f172fb` --> `94f1ac2` --> `458a882`
- **Old Commit Hash**: `7f172fb`
- **New Commit Hash**: `458a882`
- **Timestamp (IST)**: `2026-12-31 15:36:00 IST`
- **Commit Message**: `login screen`

### Progression Summary
Added `Source-Code/lib/screens/login_screen.dart` styled with the AutoGarage Manager theme tokens.
Included validated email and password fields with a show/hide password toggle icon button.
Added a full-width Login `FilledButton` and an optional bottom Register link callback.

### Keylogger Report
The staged change matches the user's request to create a login page with email, password, show/hide password, and login button.
Committed as `458a882` with commit message `login screen`.
The latest log file in `setup/keylogger/Windows/logs/` is `2026-12-31__15-00-09.log`.

---

## [7f172fb] - 2026-12-31 15:31:30 IST

- **Progression**: `cd951f0` --> `4caaa42` --> `7f172fb`
- **Old Commit Hash**: `cd951f0`
- **New Commit Hash**: `7f172fb`
- **Timestamp (IST)**: `2026-12-31 15:31:30 IST`
- **Commit Message**: `Welcome Screen`

### Progression Summary
Added `Source-Code/lib/screens/welcome_screen.dart` with the AutoGarage Manager logo badge and tagline.
Included a compact feature highlight card covering Vehicles, Service, and Insights.
Added full-width Login (`FilledButton`) and Register (`OutlinedButton`) buttons wired to optional callbacks.

### Keylogger Report
The staged change matches the user's request to create a Welcome Screen with AutoGarage Manager branding and Login/Register buttons.
Committed as `7f172fb` with commit message `Welcome Screen`.
The latest log file in `setup/keylogger/Windows/logs/` is `2026-12-31__15-00-09.log`.

---

## [cd951f0] - 2026-12-31 15:18:00 IST

- **Progression**: `ac3b80d` --> `ab5bd17` --> `cd951f0`
- **Old Commit Hash**: `ac3b80d`
- **New Commit Hash**: `cd951f0`
- **Timestamp (IST)**: `2026-12-31 15:18:00 IST`
- **Commit Message**: `create app theme`

### Progression Summary
Committed the latest keylogger session logs under `setup/keylogger/Windows/logs/`.
Recorded 41 new lines across `2026-12-31__13-03-12.log`, `2026-12-31__14-20-15.log`, and `2026-12-31__15-00-09.log`.
Kept `CHANGELOG.md` unstaged so the progression update is recorded in its own dedicated commit.

### Keylogger Report
The latest log file `setup/keylogger/Windows/logs/2026-12-31__15-00-09.log` (492 bytes) was created during this session.
Along with `2026-12-31__13-03-12.log` and `2026-12-31__14-20-15.log`, these logs are the staged files included in commit `cd951f0`.
The commit message `create app theme` was requested by the user via `/commit-progression-changelog-builder`.

---

## [ac3b80d] - 2026-12-31 13:12:51 IST

- **Progression**: `dba073b` --> `ac3b80d`
- **Old Commit Hash**: `dba073b`
- **New Commit Hash**: `ac3b80d`
- **Timestamp (IST)**: `2026-12-31 13:12:51 IST`
- **Commit Message**: `create app theme`

### Progression Summary
Replaced the minimal `AppTheme` in `Source-Code/lib/theme/app_theme.dart` with a complete modern automobile app theme for both light and dark cockpit modes.
Added centralized `AppSpacing`, `AppRadii`, and `AppColors` design tokens featuring Performance Cobalt, Electric Blue, Sport Red, Gauge Amber, and Eco Emerald.
Configured consistent typography, button themes (`Elevated`, `Filled`, `Outlined`, `Text`), hairline-bordered cards, input fields, chips, and navigation bar styles.
Also included the current session log file `setup/keylogger/Windows/logs/2026-12-31__13-03-12.log` in the commit.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__13-03-12.log` captures the session activity across VS Code and Google Chrome starting at `2026-12-31T13:03:12`.
It records navigating to `26bcs080` in Chrome (with a corrected typo from `25` to `26`).
Back in VS Code, it records staging changes with `git add .` and invoking the commit workflow with message `"create app theme"`.
This matches the staged commit `ac3b80d` directly.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
