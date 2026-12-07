From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: users-groups.pl: Ignores skelDirectory
Date: Mon, 07 Dec 2026 11:05:22 +0000
Message-ID: <76657.c7480015762@nixpkgs.nixlore.dev>
In-Reply-To: <76657@nixpkgs.nixlore.dev>
References: <76657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76657#issuecomment-7480015762
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The skel handling in `update-users-groups.pl` that this report is about no longer exists; `skelDirectory` is now only used by pam_mkhomedir.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
