From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: 0.9.607 -> 0.9.610
Date: Sat, 03 Nov 2018 19:09:20 +0000
Message-ID: <49702.c435613263@nixpkgs.nixlore.dev>
In-Reply-To: <49702@nixpkgs.nixlore.dev>
References: <49702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49702#issuecomment-435613263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49702&attempt_id=a707863a-95db-4988-96e9-9669df59c05d)

Attempted: lollypop

Partial log (click to expand)
```
Wrapping program /nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610/bin/lollypop
Wrapping program /nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610/libexec/lollypop-sp
shrinking RPATHs of ELF executables and libraries in /nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610/lib  /nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610/libexec  /nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610/bin
patching script interpreter paths in /nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610
checking for references to /build in /nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610...
wrapping `/nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610/bin/.lollypop-wrapped'...
wrapping `/nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610/bin/.lollypop-cli-wrapped'...
/nix/store/03d6fk04mnckknidbgdn4s14jdgsvv73-lollypop-0.9.610
```
