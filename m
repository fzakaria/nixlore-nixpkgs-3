From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Mon, 07 Dec 2026 23:21:16 +0000
Message-ID: <21751.c7499314884@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-7499314884
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current master the gcc wrapper (gcc-wrapper-16.2.0) no longer writes nix-support/propagated-user-env-packages (dropped from cc-wrapper in 8e557ed2c58e, 2017-08-28), and a buildEnv of gcc only exposes the wrapped binaries, no unwrapped x86_64-unknown-linux-gnu-* tools.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
