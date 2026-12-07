From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: depmod could not open directory /lib/modules/4.13.3
Date: Mon, 07 Dec 2026 11:06:56 +0000
Message-ID: <30142.c7480053025@nixpkgs.nixlore.dev>
In-Reply-To: <30142@nixpkgs.nixlore.dev>
References: <30142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30142#issuecomment-7480053025
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`depmod` is part of kmod and is needed to build kernel modules, so it will keep being available; running it by hand is not needed on NixOS.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
