From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.network.ssh.hostRSAKey` breaks activation if removed
Date: Mon, 07 Dec 2026 23:46:56 +0000
Message-ID: <34262.c7499854894@nixpkgs.nixlore.dev>
In-Reply-To: <34262@nixpkgs.nixlore.dev>
References: <34262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34262#issuecomment-7499854894
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-boot-builder.py on current master no longer aborts when initrd secrets fail for an older generation: it keeps the entry bootable and prints a warning.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
