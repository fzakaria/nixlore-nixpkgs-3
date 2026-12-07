From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implicit behavior of nixos-install --no-root-password is unexpected
Date: Mon, 07 Dec 2026 17:45:26 +0000
Message-ID: <64569.c7490861256@nixpkgs.nixlore.dev>
In-Reply-To: <64569@nixpkgs.nixlore.dev>
References: <64569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64569#issuecomment-7490861256
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the 2019 script and the current nixos-install.sh run nixos-enter with switch-to-configuration for the bootloader step whether or not --no-root-passwd is given, so the target is activated either way (only --no-bootloader skips it); this was not reproducible in 2020 either.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
