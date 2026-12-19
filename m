From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.libqofono: 0.124 -> 0.133, qt6Packages.libqofono: init
Date: Sat, 19 Dec 2026 15:22:38 +0000
Message-ID: <604494.c7869583054@nixpkgs.nixlore.dev>
In-Reply-To: <604494@nixpkgs.nixlore.dev>
References: <604494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604494#issuecomment-7869583054
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604494`
Commit: `0b26acc11336f1f6787512556a9aa6ad1542a394`

---
### `x86_64-linux`

  ✅ 10 packages built:

- kdePackages.libqofono (qt6Packages.libqofono)
- libsForQt5.libqofono
- lomiri.lomiri-indicator-network
- lomiri.lomiri-calendar-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.teleports

(results from custom passthru.tests runner below)

  33 passthru.tests entries checked (18 unique):

- kdePackages.libqofono.passthru.tests.pkg-config (check-pkg-config-libqofono)
- libsForQt5.libqofono.passthru.tests.pkg-config (check-pkg-config-libqofono)
- lomiri.lomiri-indicator-network.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- pkg-config (check-meta-pkg-config-modules-for-lomiri-indicator-network-1.2.0)
- startup (vm-test-run-ayatana-indicators)

- lomiri.lomiri-calendar-app.passthru.tests.vm (vm-test-run-lomiri-calendar-app-standalone)
- lomiri.lomiri-system-settings-unwrapped.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.5.0)
- lomiri.lomiri-system-settings.passthru.tests

- integration (vm-test-run-lomiri-desktop-appinteractions)
- pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.5.0)
- standalone (vm-test-run-lomiri-system-settings-standalone)

- lomiri.lomiri.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-ayatana-indicator-bluetooth (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- desktop-ayatana-indicator-datetime (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- desktop-ayatana-indicator-display (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- desktop-ayatana-indicator-network (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- desktop-ayatana-indicator-power (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- desktop-ayatana-indicator-session (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- desktop-ayatana-indicator-sound (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- greeter (vm-test-run-lomiri-greeter)
- keymap (vm-test-run-lomiri-keymap)

- lomiri.lomiri-session.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-ayatana-indicator-bluetooth (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- desktop-ayatana-indicator-datetime (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- desktop-ayatana-indicator-display (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- desktop-ayatana-indicator-network (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- desktop-ayatana-indicator-power (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- desktop-ayatana-indicator-session (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- desktop-ayatana-indicator-sound (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- greeter (vm-test-run-lomiri-greeter)
- keymap (vm-test-run-lomiri-keymap)

- lomiri.teleports.passthru.tests.vm (vm-test-run-teleports-standalone)
