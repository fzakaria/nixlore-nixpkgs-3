From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunny: 1.1 -> 1.2
Date: Sun, 09 Sep 2018 14:09:02 +0000
Message-ID: <46384.c419718475@nixpkgs.nixlore.dev>
In-Reply-To: <46384@nixpkgs.nixlore.dev>
References: <46384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46384#issuecomment-419718475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46384&attempt_id=6dda6e32-8a57-419d-89d3-83e6159fc7ce)

Attempted: bunny

Partial log (click to expand)
```
cp -r src/backend \
        "//nix/store/kj80kipfc9c57h3mn6c9hkz559xmbwmi-bunny-1.2/share/bunny/"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kj80kipfc9c57h3mn6c9hkz559xmbwmi-bunny-1.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kj80kipfc9c57h3mn6c9hkz559xmbwmi-bunny-1.2/bin
patching script interpreter paths in /nix/store/kj80kipfc9c57h3mn6c9hkz559xmbwmi-bunny-1.2
/nix/store/kj80kipfc9c57h3mn6c9hkz559xmbwmi-bunny-1.2/bin/bunny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/kj80kipfc9c57h3mn6c9hkz559xmbwmi-bunny-1.2...
/nix/store/kj80kipfc9c57h3mn6c9hkz559xmbwmi-bunny-1.2
```
