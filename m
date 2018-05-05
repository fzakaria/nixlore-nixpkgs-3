From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.2.2 -> 0.3.0
Date: Sat, 05 May 2018 15:12:32 +0000
Message-ID: <40003.c386812299@nixpkgs.nixlore.dev>
In-Reply-To: <40003@nixpkgs.nixlore.dev>
References: <40003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40003#issuecomment-386812299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40003&attempt_id=e1ffd223-0cd6-4153-91e1-21e78dfcad62)

Attempted: nix-pin

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqvlk6kzhinq3nq0xwhn7y4a1kz8ay63-nix-pin-0.3.0/bin
patching script interpreter paths in /nix/store/vqvlk6kzhinq3nq0xwhn7y4a1kz8ay63-nix-pin-0.3.0
/nix/store/vqvlk6kzhinq3nq0xwhn7y4a1kz8ay63-nix-pin-0.3.0/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
/nix/store/vqvlk6kzhinq3nq0xwhn7y4a1kz8ay63-nix-pin-0.3.0
```
