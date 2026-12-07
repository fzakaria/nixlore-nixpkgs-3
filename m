From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.llvm-hs doesn't pick up llvm-hs-pure dependency
Date: Mon, 07 Dec 2026 23:13:50 +0000
Message-ID: <26226.c7499153871@nixpkgs.nixlore.dev>
In-Reply-To: <26226@nixpkgs.nixlore.dev>
References: <26226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26226#issuecomment-7499153871
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triage in 2018 found this likely fixed upstream and asked for confirmation; there has been no answer since. Note that llvm-hs and llvm-hs-pure are currently marked broken in configuration-hackage2nix/broken.yaml for unrelated build failures.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
