From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.trust-store: 2.0.2 -> 2.0.4
Date: Tue, 29 Dec 2026 19:21:45 +0000
Message-ID: <590678.c8197101957@nixpkgs.nixlore.dev>
In-Reply-To: <590678@nixpkgs.nixlore.dev>
References: <590678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590678#issuecomment-8197101957
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590678 --tests`
Commit: `0056839be7522ef446b627ae24d7e31d7a32ab0d`

---
### `x86_64-linux`

  ✅ 14 tests built:

- lomiri.lomiri-system-settings.tests.pkg-config (lomiri.lomiri-system-settings-unwrapped.tests.pkg-config)
- lomiri.lomiri.tests.greeter (lomiri.lomiri-session.tests.greeter)
- lomiri.lomiri.tests.desktop-appinteractions (lomiri.lomiri-system-settings.tests.integration)
- lomiri.lomiri.tests.desktop-ayatana-indicator-power (lomiri.lomiri-session.tests.desktop-ayatana-indicator-power)
- lomiri.lomiri.tests.desktop-ayatana-indicator-bluetooth (lomiri.lomiri-session.tests.desktop-ayatana-indicator-bluetooth)
- lomiri.lomiri.tests.keymap (lomiri.lomiri-session.tests.keymap)
- lomiri.lomiri.tests.desktop-ayatana-indicator-datetime (lomiri.lomiri-session.tests.desktop-ayatana-indicator-datetime)
- lomiri.lomiri.tests.desktop-ayatana-indicator-display (lomiri.lomiri-session.tests.desktop-ayatana-indicator-display)
- lomiri.lomiri.tests.desktop-ayatana-indicator-sound (lomiri.lomiri-session.tests.desktop-ayatana-indicator-sound)
- lomiri.lomiri.tests.desktop-ayatana-indicator-network (lomiri.lomiri-session.tests.desktop-ayatana-indicator-network)
- lomiri.lomiri.tests.desktop-ayatana-indicator-session (lomiri.lomiri-session.tests.desktop-ayatana-indicator-session)
- lomiri.lomiri.tests.desktop-basics (lomiri.lomiri-session.tests.desktop-basics)
- lomiri.trust-store.tests.pkg-config
- lomiri.lomiri-system-settings.tests.standalone

  ✅ 5 packages built:

- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.trust-store
