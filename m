From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.4 -> 1.3.5
Date: Tue, 03 Jul 2018 14:28:40 +0000
Message-ID: <42913.c402177205@nixpkgs.nixlore.dev>
In-Reply-To: <42913@nixpkgs.nixlore.dev>
References: <42913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42913#issuecomment-402177205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42913&attempt_id=276dc45a-909e-4ffc-94a2-2f1270d30687)

Attempted: zstd

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-zstd-1.3.5.drv-0/source/programs'
post-installation fixup
gzipping man pages under /nix/store/l62q7xhyc4alaxm7blkqbgh6syyj94q4-zstd-1.3.5/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l62q7xhyc4alaxm7blkqbgh6syyj94q4-zstd-1.3.5/lib  /nix/store/l62q7xhyc4alaxm7blkqbgh6syyj94q4-zstd-1.3.5/bin
patching script interpreter paths in /nix/store/l62q7xhyc4alaxm7blkqbgh6syyj94q4-zstd-1.3.5
/nix/store/l62q7xhyc4alaxm7blkqbgh6syyj94q4-zstd-1.3.5/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/l62q7xhyc4alaxm7blkqbgh6syyj94q4-zstd-1.3.5/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/l62q7xhyc4alaxm7blkqbgh6syyj94q4-zstd-1.3.5/lib/libzstd.1.3.5.dylib: fixing dylib
/nix/store/l62q7xhyc4alaxm7blkqbgh6syyj94q4-zstd-1.3.5
```
