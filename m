From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiver: init at 3.0.0
Date: Thu, 08 Nov 2018 23:18:53 +0000
Message-ID: <49956.c437192253@nixpkgs.nixlore.dev>
In-Reply-To: <49956@nixpkgs.nixlore.dev>
References: <49956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49956#issuecomment-437192253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49956&attempt_id=be060ac1-f339-4678-82ba-fae604a271a7)

Attempted: archiver

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xzijjjs368srmkh0rrlz71f9y2wka5m8-archiver-3.0.0-bin
shrinking /nix/store/xzijjjs368srmkh0rrlz71f9y2wka5m8-archiver-3.0.0-bin/bin/arc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xzijjjs368srmkh0rrlz71f9y2wka5m8-archiver-3.0.0-bin/bin
patching script interpreter paths in /nix/store/xzijjjs368srmkh0rrlz71f9y2wka5m8-archiver-3.0.0-bin
checking for references to /build in /nix/store/xzijjjs368srmkh0rrlz71f9y2wka5m8-archiver-3.0.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/xzijjjs368srmkh0rrlz71f9y2wka5m8-archiver-3.0.0-bin
```
