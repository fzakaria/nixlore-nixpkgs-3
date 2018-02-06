From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 0.9.18 -> 1.0
Date: Tue, 06 Feb 2018 21:31:25 +0000
Message-ID: <34633.c363571294@nixpkgs.nixlore.dev>
In-Reply-To: <34633@nixpkgs.nixlore.dev>
References: <34633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34633#issuecomment-363571294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34633&attempt_id=1529d170-e47c-47b5-8eaf-d934ad1edf79)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g6nbksgcsx6cimvlf1p7j9c1y1p4xdkz-mu-1.0
shrinking /nix/store/g6nbksgcsx6cimvlf1p7j9c1y1p4xdkz-mu-1.0/bin/mu
gzipping man pages under /nix/store/g6nbksgcsx6cimvlf1p7j9c1y1p4xdkz-mu-1.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6nbksgcsx6cimvlf1p7j9c1y1p4xdkz-mu-1.0/bin 
patching script interpreter paths in /nix/store/g6nbksgcsx6cimvlf1p7j9c1y1p4xdkz-mu-1.0
checking for references to /tmp/nix-build-mu-1.0.drv-0 in /nix/store/g6nbksgcsx6cimvlf1p7j9c1y1p4xdkz-mu-1.0...
/nix/store/g6nbksgcsx6cimvlf1p7j9c1y1p4xdkz-mu-1.0
```
