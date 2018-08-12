From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Sun, 12 Aug 2018 17:41:28 +0000
Message-ID: <44937.c412359322@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-412359322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44937&attempt_id=4ae1daf0-8967-4243-a6cd-0b08e2e1dcc0)

Attempted: coreutils

Partial log (click to expand)
```
shrinking /nix/store/4cpmcsbq8k3j7b9mn4j9jnp1ayfavm3d-coreutils-8.29/libexec/coreutils/libstdbuf.so
shrinking /nix/store/4cpmcsbq8k3j7b9mn4j9jnp1ayfavm3d-coreutils-8.29/bin/coreutils
gzipping man pages under /nix/store/4cpmcsbq8k3j7b9mn4j9jnp1ayfavm3d-coreutils-8.29/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/4cpmcsbq8k3j7b9mn4j9jnp1ayfavm3d-coreutils-8.29/libexec  /nix/store/4cpmcsbq8k3j7b9mn4j9jnp1ayfavm3d-coreutils-8.29/bin
checking for references to /build in /nix/store/4cpmcsbq8k3j7b9mn4j9jnp1ayfavm3d-coreutils-8.29...
shrinking RPATHs of ELF executables and libraries in /nix/store/14cxds2cn138zd911zd0j8drnby6n4s6-coreutils-8.29-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/14cxds2cn138zd911zd0j8drnby6n4s6-coreutils-8.29-info...
/nix/store/4cpmcsbq8k3j7b9mn4j9jnp1ayfavm3d-coreutils-8.29
```
