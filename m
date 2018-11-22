From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Thu, 22 Nov 2018 11:46:14 +0000
Message-ID: <50873.c441005435@nixpkgs.nixlore.dev>
In-Reply-To: <50873@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#issuecomment-441005435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50873&attempt_id=f9d4dcfb-f6af-4472-ae01-e06a8ee393db)

Attempted: openiscsi

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vpsn7vkig05sfaavrsk1dlnw3vj9d7b8-pkgconf-1.5.4
shrinking /nix/store/vpsn7vkig05sfaavrsk1dlnw3vj9d7b8-pkgconf-1.5.4/bin/pkgconf
shrinking /nix/store/vpsn7vkig05sfaavrsk1dlnw3vj9d7b8-pkgconf-1.5.4/lib/libpkgconf.so.3.0.0
gzipping man pages under /nix/store/vpsn7vkig05sfaavrsk1dlnw3vj9d7b8-pkgconf-1.5.4/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vpsn7vkig05sfaavrsk1dlnw3vj9d7b8-pkgconf-1.5.4/lib  /nix/store/vpsn7vkig05sfaavrsk1dlnw3vj9d7b8-pkgconf-1.5.4/bin
patching script interpreter paths in /nix/store/vpsn7vkig05sfaavrsk1dlnw3vj9d7b8-pkgconf-1.5.4
checking for references to /build in /nix/store/vpsn7vkig05sfaavrsk1dlnw3vj9d7b8-pkgconf-1.5.4...
cannot build derivation '/nix/store/xbh0ymznp04y6wk63abi2f1cqxzzq990-open-iscsi-2.0-877.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xbh0ymznp04y6wk63abi2f1cqxzzq990-open-iscsi-2.0-877.drv' failed
```
