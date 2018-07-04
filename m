From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: 1.2 -> 1.3
Date: Wed, 04 Jul 2018 03:39:51 +0000
Message-ID: <42971.c402354079@nixpkgs.nixlore.dev>
In-Reply-To: <42971@nixpkgs.nixlore.dev>
References: <42971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42971#issuecomment-402354079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42971&attempt_id=48bb4155-7791-475f-aac4-cabfd3329a92)

Attempted: pdd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mwv0y87m5x73xslyq4zar4vxxdvfwww7-pdd-1.3
gzipping man pages under /nix/store/mwv0y87m5x73xslyq4zar4vxxdvfwww7-pdd-1.3/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mwv0y87m5x73xslyq4zar4vxxdvfwww7-pdd-1.3/bin
patching script interpreter paths in /nix/store/mwv0y87m5x73xslyq4zar4vxxdvfwww7-pdd-1.3
/nix/store/mwv0y87m5x73xslyq4zar4vxxdvfwww7-pdd-1.3/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/mwv0y87m5x73xslyq4zar4vxxdvfwww7-pdd-1.3...
wrapping `/nix/store/mwv0y87m5x73xslyq4zar4vxxdvfwww7-pdd-1.3/bin/pdd'...
/nix/store/mwv0y87m5x73xslyq4zar4vxxdvfwww7-pdd-1.3
```
