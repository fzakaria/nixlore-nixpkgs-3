From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mir_2_15: Fix compat with nettle 4.x
Date: Mon, 28 Dec 2026 20:41:14 +0000
Message-ID: <608301.c8163665296@nixpkgs.nixlore.dev>
In-Reply-To: <608301@nixpkgs.nixlore.dev>
References: <608301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608301#issuecomment-8163665296
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608301 --tests`
Commit: `21363dd883c7d15b40ad4b64de9ecc98ccc4e42e`

---
### `x86_64-linux`

  ✅ 13 tests built:

- lomiri.qtmir.tests.greeter (lomiri.lomiri.tests.greeter)
- lomiri.qtmir.tests.keymap (lomiri.lomiri-session.tests.keymap, lomiri.lomiri.tests.keymap)
- lomiri.qtmir.tests.desktop-ayatana-indicator-datetime (lomiri.lomiri.tests.desktop-ayatana-indicator-datetime)
- lomiri.qtmir.tests.desktop-ayatana-indicator-bluetooth (lomiri.lomiri.tests.desktop-ayatana-indicator-bluetooth)
- lomiri.qtmir.tests.desktop-basics (lomiri.lomiri.tests.desktop-basics)
- lomiri.qtmir.tests.desktop-ayatana-indicator-network (lomiri.lomiri.tests.desktop-ayatana-indicator-network)
- lomiri.qtmir.tests.desktop-ayatana-indicator-session (lomiri.lomiri-session.tests.desktop-ayatana-indicator-session, lomiri.lomiri.tests.desktop-ayatana-indicator-session)
- lomiri.qtmir.tests.desktop-ayatana-indicator-display (lomiri.lomiri.tests.desktop-ayatana-indicator-display)
- lomiri.qtmir.tests.desktop-ayatana-indicator-sound (lomiri.lomiri.tests.desktop-ayatana-indicator-sound)
- lomiri.qtmir.tests.desktop-ayatana-indicator-power (lomiri.lomiri.tests.desktop-ayatana-indicator-power)
- lomiri.qtmir.tests.desktop-appinteractions (lomiri.lomiri.tests.desktop-appinteractions)
- mir_2_15.tests.pkg-config
- lomiri.qtmir.tests.pkg-config

  ✅ 4 packages built:

- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.qtmir
- mir_2_15
