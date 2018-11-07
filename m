From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.12.2 -> 1.23.3
Date: Wed, 07 Nov 2018 05:42:23 +0000
Message-ID: <49857.c436511451@nixpkgs.nixlore.dev>
In-Reply-To: <49857@nixpkgs.nixlore.dev>
References: <49857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49857#issuecomment-436511451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49857&attempt_id=9deae0e8-9938-49b2-a1eb-98c4fdcccaac)

Attempted: libinput

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pmcpgq4yyg6z93l5ws5pjrz6prh8r1pv-libinput-1.12.3/lib
patching script interpreter paths in /nix/store/pmcpgq4yyg6z93l5ws5pjrz6prh8r1pv-libinput-1.12.3
checking for references to /build in /nix/store/pmcpgq4yyg6z93l5ws5pjrz6prh8r1pv-libinput-1.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/h2p14v9qlsp7b41i7xwd3arngfg16fwc-libinput-1.12.3-dev
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2p14v9qlsp7b41i7xwd3arngfg16fwc-libinput-1.12.3-dev/lib
patching script interpreter paths in /nix/store/h2p14v9qlsp7b41i7xwd3arngfg16fwc-libinput-1.12.3-dev
checking for references to /build in /nix/store/h2p14v9qlsp7b41i7xwd3arngfg16fwc-libinput-1.12.3-dev...
/nix/store/7466wdzd83yzn4526gbm6wczhi4nphxp-libinput-1.12.3-bin
```
