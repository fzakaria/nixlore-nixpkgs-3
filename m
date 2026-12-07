From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error description for option conflicts
Date: Mon, 07 Dec 2026 23:45:29 +0000
Message-ID: <15747.c7499823608@nixpkgs.nixlore.dev>
In-Reply-To: <15747@nixpkgs.nixlore.dev>
References: <15747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15747#issuecomment-7499823608
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option conflict errors now suggest `lib.mkForce value` or `lib.mkDefault value` (fe734efc9c2c, lib/options.nix), on top of #62712; the remaining <unknown-file> part is tracked in #15417.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
