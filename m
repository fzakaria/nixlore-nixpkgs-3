From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 1.0.1 -> 1.2.1
Date: Wed, 21 Nov 2018 12:15:15 +0000
Message-ID: <50767.c440642398@nixpkgs.nixlore.dev>
In-Reply-To: <50767@nixpkgs.nixlore.dev>
References: <50767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50767#issuecomment-440642398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50767&attempt_id=2d0df509-3ac5-4023-a1d0-17da57ffa42f)

Attempted: lego

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zq50b0r3csyj2dm2cyf0b1s7crc6mq73-lego-1.2.1-bin
shrinking /nix/store/zq50b0r3csyj2dm2cyf0b1s7crc6mq73-lego-1.2.1-bin/bin/lego
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zq50b0r3csyj2dm2cyf0b1s7crc6mq73-lego-1.2.1-bin/bin
patching script interpreter paths in /nix/store/zq50b0r3csyj2dm2cyf0b1s7crc6mq73-lego-1.2.1-bin
checking for references to /build in /nix/store/zq50b0r3csyj2dm2cyf0b1s7crc6mq73-lego-1.2.1-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/zq50b0r3csyj2dm2cyf0b1s7crc6mq73-lego-1.2.1-bin
```
