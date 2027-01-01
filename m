From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-schemas: 0.1.13 -> 0.1.14
Date: Fri, 01 Jan 2027 14:31:26 +0000
Message-ID: <609906.r6583960098@nixpkgs.nixlore.dev>
In-Reply-To: <609906@nixpkgs.nixlore.dev>
References: <609906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609906#pullrequestreview-6583960098
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609906 --tests`
Commit: `3acfec4ae98392594e953cd60b1680c6cc805869`

---
### `x86_64-linux`

  ✅ 16 tests built:

- lomiri-qt6.lomiri-schemas.tests.pkg-config
- lomiri.lomiri-schemas.tests.pkg-config
- lomiri.lomiri-indicator-datetime.tests.lomiri (lomiri.lomiri-session.tests.desktop-ayatana-indicator-datetime, lomiri.lomiri.tests.desktop-ayatana-indicator-datetime)
- ayatana-indicator-display.tests.lomiri (lomiri.lomiri-session.tests.desktop-ayatana-indicator-display, lomiri.lomiri.tests.desktop-ayatana-indicator-display)
- ayatana-indicator-sound.tests.lomiri (lomiri.lomiri-session.tests.desktop-ayatana-indicator-sound, lomiri.lomiri.tests.desktop-ayatana-indicator-sound)
- ayatana-indicator-power.tests.lomiri (lomiri.lomiri-session.tests.desktop-ayatana-indicator-power, lomiri.lomiri.tests.desktop-ayatana-indicator-power)
- lomiri.lomiri-system-settings.tests.pkg-config (lomiri.lomiri-system-settings-unwrapped.tests.pkg-config)
- lomiri.lomiri.tests.desktop-ayatana-indicator-bluetooth (lomiri.lomiri-session.tests.desktop-ayatana-indicator-bluetooth)
- lomiri.lomiri.tests.desktop-ayatana-indicator-network (lomiri.lomiri-session.tests.desktop-ayatana-indicator-network)
- ayatana-indicator-power.tests.startup (ayatana-indicator-display.tests.startup, ayatana-indicator-sound.tests.startup, lomiri.lomiri-indicator-datetime.tests.startup)
- lomiri.lomiri.tests.desktop-appinteractions (lomiri.lomiri-system-settings.tests.integration)
- lomiri.lomiri-system-settings.tests.standalone
- lomiri.lomiri.tests.greeter (lomiri.lomiri-session.tests.greeter)
- lomiri.lomiri.tests.desktop-ayatana-indicator-session (lomiri.lomiri-session.tests.desktop-ayatana-indicator-session)
- lomiri.lomiri.tests.desktop-basics (lomiri.lomiri-session.tests.desktop-basics)
- lomiri.lomiri.tests.keymap (lomiri.lomiri-session.tests.keymap)

  ✅ 10 packages built:

- lomiri-qt6.lomiri-schemas
- lomiri.lomiri-schemas
- ayatana-indicator-power
- ayatana-indicator-sound
- lomiri.lomiri-indicator-datetime
- ayatana-indicator-display
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
