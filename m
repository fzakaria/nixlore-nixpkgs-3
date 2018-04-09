From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: enable musl-gcc, ld.musl-clang, musl-clang
Date: Mon, 09 Apr 2018 15:36:23 +0000
Message-ID: <38651.c379795219@nixpkgs.nixlore.dev>
In-Reply-To: <38651@nixpkgs.nixlore.dev>
References: <38651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38651#issuecomment-379795219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38651&attempt_id=f0247c3c-abe1-4d62-89b6-934dee21a879)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nxxjsl5mylvq18760q6vwc1zbwa0r95r-musl-1.1.19-dev
patching script interpreter paths in /nix/store/nxxjsl5mylvq18760q6vwc1zbwa0r95r-musl-1.1.19-dev
/nix/store/nxxjsl5mylvq18760q6vwc1zbwa0r95r-musl-1.1.19-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/nxxjsl5mylvq18760q6vwc1zbwa0r95r-musl-1.1.19-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/nxxjsl5mylvq18760q6vwc1zbwa0r95r-musl-1.1.19-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/nxxjsl5mylvq18760q6vwc1zbwa0r95r-musl-1.1.19-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/027bdnw4jfzbnly85p1zkrwb6n2pl7yc-musl-1.1.19-debug
patching script interpreter paths in /nix/store/027bdnw4jfzbnly85p1zkrwb6n2pl7yc-musl-1.1.19-debug
checking for references to /build in /nix/store/027bdnw4jfzbnly85p1zkrwb6n2pl7yc-musl-1.1.19-debug...
/nix/store/yjxqi1vvz4lgvrysbwx0v95ykycfwqcr-musl-1.1.19
```
