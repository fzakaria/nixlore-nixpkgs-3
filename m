From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pythonix: 0.1.0 -> 0.1.1
Date: Fri, 15 Jun 2018 11:40:04 +0000
Message-ID: <42065.c397595111@nixpkgs.nixlore.dev>
In-Reply-To: <42065@nixpkgs.nixlore.dev>
References: <42065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42065#issuecomment-397595111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42065&attempt_id=0b2fdfd8-b8cf-4b7f-b10e-63693571d53d)

Attempted: python3.pkgs.pythonix

Partial log (click to expand)
```
[5/5] Linking target src/nix.so.
installing
install flags: install
[0/1] Installing files.
Installing src/nix.so to /nix/store/hlhcrzhfp4m2by3kxj1p1dxggvfys47x-pythonix-0.1.4/lib/python3.6/site-packages/nix.so
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hlhcrzhfp4m2by3kxj1p1dxggvfys47x-pythonix-0.1.4/lib
patching script interpreter paths in /nix/store/hlhcrzhfp4m2by3kxj1p1dxggvfys47x-pythonix-0.1.4
/nix/store/hlhcrzhfp4m2by3kxj1p1dxggvfys47x-pythonix-0.1.4
```
