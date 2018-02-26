From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.23 -> 2.23.2
Date: Mon, 26 Feb 2018 05:27:13 +0000
Message-ID: <35644.c368393915@nixpkgs.nixlore.dev>
In-Reply-To: <35644@nixpkgs.nixlore.dev>
References: <35644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35644#issuecomment-368393915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35644&attempt_id=8f4d3b97-77d1-4f1e-a136-6cf70da7ba24)

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/9nazbm32h58mgzyfac0flmv9z2by5ld0-feh-2.23.2/share': Directory not empty
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nazbm32h58mgzyfac0flmv9z2by5ld0-feh-2.23.2/bin
patching script interpreter paths in /nix/store/9nazbm32h58mgzyfac0flmv9z2by5ld0-feh-2.23.2
gzipping man pages under /nix/store/y6vnpni2p5ajyiz6j5nzlym4dzlmvcc6-feh-2.23.2-man/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/y6vnpni2p5ajyiz6j5nzlym4dzlmvcc6-feh-2.23.2-man
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x65b6wmv2kja2m875fmp8gfdf14qqkzl-feh-2.23.2-doc
/nix/store/9nazbm32h58mgzyfac0flmv9z2by5ld0-feh-2.23.2
```
