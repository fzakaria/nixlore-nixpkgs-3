From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.12.0 -> 3.13.0
Date: Wed, 28 Feb 2018 05:18:32 +0000
Message-ID: <36091.c369124733@nixpkgs.nixlore.dev>
In-Reply-To: <36091@nixpkgs.nixlore.dev>
References: <36091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36091#issuecomment-369124733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36091&attempt_id=da6bead2-a081-4029-8bf6-44434d63286e)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/0s7rz5rkcf2fnk878jch7fsapji0dfl1-wolfssl-3.13.0-doc
checking for references to /tmp/nix-build-wolfssl-3.13.0.drv-0 in /nix/store/0s7rz5rkcf2fnk878jch7fsapji0dfl1-wolfssl-3.13.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/hsj9gxqgx1rycrhwc8x3bn96h3xc7j16-wolfssl-3.13.0-lib
shrinking /nix/store/hsj9gxqgx1rycrhwc8x3bn96h3xc7j16-wolfssl-3.13.0-lib/lib/libwolfssl.so.15.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hsj9gxqgx1rycrhwc8x3bn96h3xc7j16-wolfssl-3.13.0-lib/lib 
patching script interpreter paths in /nix/store/hsj9gxqgx1rycrhwc8x3bn96h3xc7j16-wolfssl-3.13.0-lib
checking for references to /tmp/nix-build-wolfssl-3.13.0.drv-0 in /nix/store/hsj9gxqgx1rycrhwc8x3bn96h3xc7j16-wolfssl-3.13.0-lib...
/nix/store/pcakgwgq8k7ad2x10ji9z054z87z1pca-wolfssl-3.13.0
```
