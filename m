From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: APL keyboard layout not accessible
Date: Mon, 07 Dec 2026 13:49:43 +0000
Message-ID: <82763.c7484085129@nixpkgs.nixlore.dev>
In-Reply-To: <82763@nixpkgs.nixlore.dev>
References: <82763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82763#issuecomment-7484085129
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `apl` layout now compiles: `us,apl` with `grp:switch` and `apl(dyalog)` both build a keymap with xkbcli (libxkbcommon 1.13.2) and xkbcomp 1.5.0 against xkeyboard-config 2.49, where the original error was a syntax error in the `apl` symbols file.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
