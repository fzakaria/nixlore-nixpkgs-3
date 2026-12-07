From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fonts.fontconfig.defaultFonts.emoji` does not work for some fonts
Date: Mon, 07 Dec 2026 23:18:48 +0000
Message-ID: <86713.c7499263036@nixpkgs.nixlore.dev>
In-Reply-To: <86713@nixpkgs.nixlore.dev>
References: <86713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86713#issuecomment-7499263036
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause was the penultimate fontconfig configuration, which is no longer used; the emoji default font is covered by nixos/tests/fontconfig-default-fonts.nix.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
