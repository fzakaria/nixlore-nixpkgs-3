From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bb: add Darwin compatibility
Date: Mon, 29 Oct 2018 11:01:54 +0000
Message-ID: <49079.c433869905@nixpkgs.nixlore.dev>
In-Reply-To: <49079@nixpkgs.nixlore.dev>
References: <49079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49079#issuecomment-433869905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49079&attempt_id=4fe89013-938c-4285-a7c7-8bd0ba8109f9)

Attempted: bb

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/45yhpr2wnr3fcyffhs7b5gkvigycmns1-bb-1.3rc1/man to /nix/store/45yhpr2wnr3fcyffhs7b5gkvigycmns1-bb-1.3rc1/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/45yhpr2wnr3fcyffhs7b5gkvigycmns1-bb-1.3rc1
shrinking /nix/store/45yhpr2wnr3fcyffhs7b5gkvigycmns1-bb-1.3rc1/bin/bb
gzipping man pages under /nix/store/45yhpr2wnr3fcyffhs7b5gkvigycmns1-bb-1.3rc1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/45yhpr2wnr3fcyffhs7b5gkvigycmns1-bb-1.3rc1/bin
patching script interpreter paths in /nix/store/45yhpr2wnr3fcyffhs7b5gkvigycmns1-bb-1.3rc1
checking for references to /build in /nix/store/45yhpr2wnr3fcyffhs7b5gkvigycmns1-bb-1.3rc1...
/nix/store/45yhpr2wnr3fcyffhs7b5gkvigycmns1-bb-1.3rc1
```
