From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong `self` and `pkgs` names in `all-packages.nix`
Date: Mon, 07 Dec 2026 23:47:04 +0000
Message-ID: <34881.c7499857690@nixpkgs.nixlore.dev>
In-Reply-To: <34881@nixpkgs.nixlore.dev>
References: <34881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34881#issuecomment-7499857690
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As roberth noted in 2022, the old `self` is long gone; all-packages.nix now simply takes `pkgs`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
