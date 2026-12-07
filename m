From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstan: Building models fills up /run/user/1000, then fails
Date: Mon, 07 Dec 2026 13:49:06 +0000
Message-ID: <85590.c7484069120@nixpkgs.nixlore.dev>
In-Reply-To: <85590@nixpkgs.nixlore.dev>
References: <85590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85590#issuecomment-7484069120
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in the thread, this is not a nixpkgs bug: the compiler writes temporary files to `TMPDIR`, which can be pointed at a larger filesystem.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
