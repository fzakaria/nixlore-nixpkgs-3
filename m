From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc service: host names from /etc/hosts don't work when chroot is used
Date: Mon, 07 Dec 2026 15:46:48 +0000
Message-ID: <23853.c7487497594@nixpkgs.nixlore.dev>
In-Reply-To: <23853@nixpkgs.nixlore.dev>
References: <23853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23853#issuecomment-7487497594
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tinc module no longer enables chroot by default since c819ee9b672f (2021), and the option description now warns that chroot breaks DNS and /etc/hosts resolution.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
