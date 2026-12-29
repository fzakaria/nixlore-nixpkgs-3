From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.timed: 3.6.24 -> 3.6.25
Date: Tue, 29 Dec 2026 20:04:24 +0000
Message-ID: <607730.r6550688691@nixpkgs.nixlore.dev>
In-Reply-To: <607730@nixpkgs.nixlore.dev>
References: <607730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607730#pullrequestreview-6550688691
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607730 --tests`
Commit: `b89eb504fce6b1e1cfc932fe91856a768f5ea738`

---
### `x86_64-linux`

  ✅ 18 tests built:

- libsForQt5.timed.tests.pkg-config
- kdePackages.timed.tests.pkg-config (qt6Packages.timed.tests.pkg-config)
- lomiri.lomiri-calendar-app.tests.vm
- lomiri.lomiri.tests.greeter (lomiri.lomiri-session.tests.greeter)
- lomiri.lomiri-system-settings.tests.pkg-config (lomiri.lomiri-system-settings-unwrapped.tests.pkg-config)
- lomiri.lomiri-indicator-datetime.tests.startup
- lomiri.lomiri.tests.desktop-ayatana-indicator-sound (lomiri.lomiri-session.tests.desktop-ayatana-indicator-sound)
- lomiri.lomiri.tests.desktop-ayatana-indicator-bluetooth (lomiri.lomiri-session.tests.desktop-ayatana-indicator-bluetooth)
- lomiri.lomiri-indicator-datetime.tests.lomiri (lomiri.lomiri-session.tests.desktop-ayatana-indicator-datetime, lomiri.lomiri.te>
- lomiri.lomiri.tests.desktop-basics (lomiri.lomiri-session.tests.desktop-basics)
- lomiri.lomiri.tests.desktop-ayatana-indicator-session (lomiri.lomiri-session.tests.desktop-ayatana-indicator-session)
- lomiri.lomiri.tests.desktop-ayatana-indicator-power (lomiri.lomiri-session.tests.desktop-ayatana-indicator-power)
- lomiri.lomiri.tests.desktop-ayatana-indicator-display (lomiri.lomiri-session.tests.desktop-ayatana-indicator-display)
- lomiri.lomiri.tests.desktop-ayatana-indicator-network (lomiri.lomiri-session.tests.desktop-ayatana-indicator-network)
- lomiri.lomiri.tests.desktop-appinteractions (lomiri.lomiri-system-settings.tests.integration)
- mkcal.tests.pkg-config
- lomiri.lomiri-system-settings.tests.standalone
- lomiri.lomiri.tests.keymap (lomiri.lomiri-session.tests.keymap)

  ✅ 10 packages built:

- libsForQt5.timed
- kdePackages.timed (qt6Packages.timed)
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-calendar-app
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- mkcal
- qtorganizer-mkcal

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
