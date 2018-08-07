From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silver-searcher: 2.1.0 -> 2.2.0
Date: Tue, 07 Aug 2018 13:32:50 +0000
Message-ID: <44613.c411057179@nixpkgs.nixlore.dev>
In-Reply-To: <44613@nixpkgs.nixlore.dev>
References: <44613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44613#issuecomment-411057179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44613&attempt_id=2b6c6917-314b-45aa-8e5c-7d77ab9cb850)

Attempted: silver-searcher

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v2fvkf5d7zzj06c97acnwldg4k6kgvgp-silver-searcher-2.2.0
shrinking /nix/store/v2fvkf5d7zzj06c97acnwldg4k6kgvgp-silver-searcher-2.2.0/bin/ag
gzipping man pages under /nix/store/v2fvkf5d7zzj06c97acnwldg4k6kgvgp-silver-searcher-2.2.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2fvkf5d7zzj06c97acnwldg4k6kgvgp-silver-searcher-2.2.0/bin
patching script interpreter paths in /nix/store/v2fvkf5d7zzj06c97acnwldg4k6kgvgp-silver-searcher-2.2.0
checking for references to /build in /nix/store/v2fvkf5d7zzj06c97acnwldg4k6kgvgp-silver-searcher-2.2.0...
/nix/store/v2fvkf5d7zzj06c97acnwldg4k6kgvgp-silver-searcher-2.2.0
```
