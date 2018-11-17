From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.06.14 -> 0.09.46
Date: Sat, 17 Nov 2018 15:39:16 +0000
Message-ID: <50506.c439626013@nixpkgs.nixlore.dev>
In-Reply-To: <50506@nixpkgs.nixlore.dev>
References: <50506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50506#issuecomment-439626013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50506&attempt_id=4263011c-f954-4743-ad63-ff15229917a5)

Attempted: stress-ng

Partial log (click to expand)
```
cp -rp example-jobs/*.job /nix/store/v08nag15sbdjd1y3vhxh7sfkapb46bd3-stress-ng-0.09.46/share/stress-ng/example-jobs
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v08nag15sbdjd1y3vhxh7sfkapb46bd3-stress-ng-0.09.46
shrinking /nix/store/v08nag15sbdjd1y3vhxh7sfkapb46bd3-stress-ng-0.09.46/bin/stress-ng
gzipping man pages under /nix/store/v08nag15sbdjd1y3vhxh7sfkapb46bd3-stress-ng-0.09.46/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v08nag15sbdjd1y3vhxh7sfkapb46bd3-stress-ng-0.09.46/bin
patching script interpreter paths in /nix/store/v08nag15sbdjd1y3vhxh7sfkapb46bd3-stress-ng-0.09.46
checking for references to /build in /nix/store/v08nag15sbdjd1y3vhxh7sfkapb46bd3-stress-ng-0.09.46...
/nix/store/v08nag15sbdjd1y3vhxh7sfkapb46bd3-stress-ng-0.09.46
```
