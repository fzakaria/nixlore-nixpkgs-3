From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.trust-store: 2.0.2 -> 2.0.4
Date: Fri, 20 Nov 2026 01:32:52 +0000
Message-ID: <590678.c7027572265@nixpkgs.nixlore.dev>
In-Reply-To: <590678@nixpkgs.nixlore.dev>
References: <590678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590678#issuecomment-7027572265
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120013252.bSuLODIHByfWIkTg7rkXlanXtBoSwL_ULy5VQB09ZiE@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590678`
Commit: `3cb2231af261e1ef14966ed6872d4ba2d9e206e4`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.trust-store

(results from custom passthru.tests runner below)

  27 passthru.tests entries built (14 unique):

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

- lomiri.lomiri-system-settings.passthru.tests

- integration (vm-test-run-lomiri-desktop-appinteractions)
- pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.5.0)
- standalone (vm-test-run-lomiri-system-settings-standalone)

- lomiri.lomiri-system-settings-unwrapped.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.5.0)
- lomiri.trust-store.passthru.tests.pkg-config (check-pkg-config-trust-store)
