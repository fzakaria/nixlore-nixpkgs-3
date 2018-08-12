From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Sun, 12 Aug 2018 17:20:22 +0000
Message-ID: <44937.c412357883@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-412357883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44937&attempt_id=30a45c00-3f70-4a10-affe-5b34e1523945)

Attempted: coreutils

Partial log (click to expand)
```
shrinking /nix/store/6gbqqzl2qjvfms568v1s0sdsvg2qghqy-coreutils-8.29/bin/coreutils
shrinking /nix/store/6gbqqzl2qjvfms568v1s0sdsvg2qghqy-coreutils-8.29/libexec/coreutils/libstdbuf.so
gzipping man pages under /nix/store/6gbqqzl2qjvfms568v1s0sdsvg2qghqy-coreutils-8.29/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/6gbqqzl2qjvfms568v1s0sdsvg2qghqy-coreutils-8.29/libexec  /nix/store/6gbqqzl2qjvfms568v1s0sdsvg2qghqy-coreutils-8.29/bin
checking for references to /build in /nix/store/6gbqqzl2qjvfms568v1s0sdsvg2qghqy-coreutils-8.29...
shrinking RPATHs of ELF executables and libraries in /nix/store/3lcd9n8h7ivvqp8pk6ybm0m18lqx1yy1-coreutils-8.29-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/3lcd9n8h7ivvqp8pk6ybm0m18lqx1yy1-coreutils-8.29-info...
/nix/store/6gbqqzl2qjvfms568v1s0sdsvg2qghqy-coreutils-8.29
```
