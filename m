From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nostdinc/nolibc flags not respected in wrapper-cc
Date: Mon, 07 Dec 2026 15:47:20 +0000
Message-ID: <44530.c7487513533@nixpkgs.nixlore.dev>
In-Reply-To: <44530@nixpkgs.nixlore.dev>
References: <44530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44530#issuecomment-7487513533
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked on current master: with `-nostdinc`, the wrapped clang 21 and gcc have an empty system include search list. The `-nolibc` unused-argument warning comes from clang itself when compiling with `-c`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
