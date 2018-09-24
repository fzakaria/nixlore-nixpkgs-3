From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISO/OVA closure size reductions
Date: Mon, 24 Sep 2018 20:26:14 +0000
Message-ID: <47296.c424112873@nixpkgs.nixlore.dev>
In-Reply-To: <47296@nixpkgs.nixlore.dev>
References: <47296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47296#issuecomment-424112873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47296&attempt_id=82fc56c6-d4b1-4c3f-9b5f-aeb61e322931)

Attempted: nfs-utils

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6fxp43i7g20nxyh0hk4v5nz8i8w1p41-nfs-utils-2.3.2-lib/lib
patching script interpreter paths in /nix/store/x6fxp43i7g20nxyh0hk4v5nz8i8w1p41-nfs-utils-2.3.2-lib
checking for references to /build in /nix/store/x6fxp43i7g20nxyh0hk4v5nz8i8w1p41-nfs-utils-2.3.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/mnz9kzg6ia4krifvng5ymv24ccpajp6j-nfs-utils-2.3.2-man
gzipping man pages under /nix/store/mnz9kzg6ia4krifvng5ymv24ccpajp6j-nfs-utils-2.3.2-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mnz9kzg6ia4krifvng5ymv24ccpajp6j-nfs-utils-2.3.2-man
checking for references to /build in /nix/store/mnz9kzg6ia4krifvng5ymv24ccpajp6j-nfs-utils-2.3.2-man...
/nix/store/5p908f1zkzdsmnnvf11mzfjm57mmgv6q-nfs-utils-2.3.2
```
