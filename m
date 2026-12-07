From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative configuration of initrd networking
Date: Mon, 07 Dec 2026 22:16:20 +0000
Message-ID: <12800.c7497855735@nixpkgs.nixlore.dev>
In-Reply-To: <12800@nixpkgs.nixlore.dev>
References: <12800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12800#issuecomment-7497855735
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scripted stage 1 is gone. Initrd networking is now configured declaratively with systemd-networkd through `boot.initrd.systemd.network`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
