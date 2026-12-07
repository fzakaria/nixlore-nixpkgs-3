From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 + lightdm + home-manager cannot log in
Date: Mon, 07 Dec 2026 13:49:01 +0000
Message-ID: <70142.c7484066698@nixpkgs.nixlore.dev>
In-Reply-To: <70142@nixpkgs.nixlore.dev>
References: <70142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70142#issuecomment-7484066698
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The login failure was fixed by configuration (`services.xserver.desktopManager.xterm.enable = true`), and the remaining part was tracked as a home-manager documentation issue (home-manager#1116).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
