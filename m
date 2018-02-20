From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.8.1 -> 0.8.2
Date: Tue, 20 Feb 2018 10:24:40 +0000
Message-ID: <35212.c366933126@nixpkgs.nixlore.dev>
In-Reply-To: <35212@nixpkgs.nixlore.dev>
References: <35212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35212#issuecomment-366933126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35212&attempt_id=80086f06-0de2-4234-b5c9-818143b2cd48)

Partial log (click to expand)
```
shrinking /nix/store/2xzclkdhc0rfwia9j3yhb9g43bxa8fwi-restic-0.8.2-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/2xzclkdhc0rfwia9j3yhb9g43bxa8fwi-restic-0.8.2-bin/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2xzclkdhc0rfwia9j3yhb9g43bxa8fwi-restic-0.8.2-bin/bin 
patching script interpreter paths in /nix/store/2xzclkdhc0rfwia9j3yhb9g43bxa8fwi-restic-0.8.2-bin
checking for references to /tmp/nix-build-restic-0.8.2.drv-0 in /nix/store/2xzclkdhc0rfwia9j3yhb9g43bxa8fwi-restic-0.8.2-bin...
cannot find section .dynamic
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
/nix/store/2xzclkdhc0rfwia9j3yhb9g43bxa8fwi-restic-0.8.2-bin
```
