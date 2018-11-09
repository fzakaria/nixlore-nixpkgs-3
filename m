From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] up: init at 0.3.1
Date: Fri, 09 Nov 2018 13:39:43 +0000
Message-ID: <50018.c437362164@nixpkgs.nixlore.dev>
In-Reply-To: <50018@nixpkgs.nixlore.dev>
References: <50018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50018#issuecomment-437362164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50018&attempt_id=f42945e6-b0e7-4812-8f40-78a88f628b38)

Attempted: up

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9p4gf87s54jz2f4vbls8y5sf8ma7bjqf-up-0.3.1-bin
shrinking /nix/store/9p4gf87s54jz2f4vbls8y5sf8ma7bjqf-up-0.3.1-bin/bin/up
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9p4gf87s54jz2f4vbls8y5sf8ma7bjqf-up-0.3.1-bin/bin
patching script interpreter paths in /nix/store/9p4gf87s54jz2f4vbls8y5sf8ma7bjqf-up-0.3.1-bin
checking for references to /build in /nix/store/9p4gf87s54jz2f4vbls8y5sf8ma7bjqf-up-0.3.1-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/9p4gf87s54jz2f4vbls8y5sf8ma7bjqf-up-0.3.1-bin
```
