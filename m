From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Tue, 07 Aug 2018 18:34:53 +0000
Message-ID: <44632.c411157660@nixpkgs.nixlore.dev>
In-Reply-To: <44632@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#issuecomment-411157660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44632&attempt_id=461ce7e3-cf6b-47bc-80b2-475b63ed38fe)

Attempted: putty

Partial log (click to expand)
```
shrinking /nix/store/c4bcx591az0aplf1m81ij2d2y9c16pk7-putty-0.70/bin/putty
shrinking /nix/store/c4bcx591az0aplf1m81ij2d2y9c16pk7-putty-0.70/bin/plink
shrinking /nix/store/c4bcx591az0aplf1m81ij2d2y9c16pk7-putty-0.70/bin/pterm
shrinking /nix/store/c4bcx591az0aplf1m81ij2d2y9c16pk7-putty-0.70/bin/puttygen
gzipping man pages under /nix/store/c4bcx591az0aplf1m81ij2d2y9c16pk7-putty-0.70/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4bcx591az0aplf1m81ij2d2y9c16pk7-putty-0.70/bin
patching script interpreter paths in /nix/store/c4bcx591az0aplf1m81ij2d2y9c16pk7-putty-0.70
checking for references to /build in /nix/store/c4bcx591az0aplf1m81ij2d2y9c16pk7-putty-0.70...
/nix/store/c4bcx591az0aplf1m81ij2d2y9c16pk7-putty-0.70
```
