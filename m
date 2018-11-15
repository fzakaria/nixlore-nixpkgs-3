From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.6.0 -> 0.6.1
Date: Thu, 15 Nov 2018 12:53:52 +0000
Message-ID: <50397.c439030302@nixpkgs.nixlore.dev>
In-Reply-To: <50397@nixpkgs.nixlore.dev>
References: <50397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50397#issuecomment-439030302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50397&attempt_id=8592e52d-d108-45a2-a01c-d9f5e1f7622a)

Attempted: nix-review

Partial log (click to expand)
```
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/37200/head:refs/nix-review/1
$ git worktree add ./.review/pr-37200 hash1
$ git merge --no-commit hash2
Building in /build/nix-review-g8_5qf76
$ nix-shell --no-out-link --keep-going --max-jobs 64 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
https://github.com/NixOS/nixpkgs/pull/37200
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/zs505llvm8va6y7q91ml15dkabmx8wp1-nix-review-0.6.1
```
