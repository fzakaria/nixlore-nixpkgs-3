From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiggle: 1.0 -> 1.1
Date: Wed, 28 Feb 2018 05:17:45 +0000
Message-ID: <36090.c369124591@nixpkgs.nixlore.dev>
In-Reply-To: <36090@nixpkgs.nixlore.dev>
References: <36090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36090#issuecomment-369124591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36090&attempt_id=ef535c95-6a0c-426c-a9cc-35f5f8912f2e)

Partial log (click to expand)
```
install -m 644 wiggle.1 /nix/store/hs0xavmd2pyi30l05s20hp5q70bc63br-wiggle-1.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hs0xavmd2pyi30l05s20hp5q70bc63br-wiggle-1.1
shrinking /nix/store/hs0xavmd2pyi30l05s20hp5q70bc63br-wiggle-1.1/bin/wiggle
gzipping man pages under /nix/store/hs0xavmd2pyi30l05s20hp5q70bc63br-wiggle-1.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hs0xavmd2pyi30l05s20hp5q70bc63br-wiggle-1.1/bin 
patching script interpreter paths in /nix/store/hs0xavmd2pyi30l05s20hp5q70bc63br-wiggle-1.1
checking for references to /tmp/nix-build-wiggle-1.1.drv-0 in /nix/store/hs0xavmd2pyi30l05s20hp5q70bc63br-wiggle-1.1...
/nix/store/hs0xavmd2pyi30l05s20hp5q70bc63br-wiggle-1.1
```
