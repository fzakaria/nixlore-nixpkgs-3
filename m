From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proverif: 1.97pl1 -> 2.00
Date: Tue, 22 May 2018 11:08:24 +0000
Message-ID: <40911.c390952102@nixpkgs.nixlore.dev>
In-Reply-To: <40911@nixpkgs.nixlore.dev>
References: <40911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40911#issuecomment-390952102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40911&attempt_id=acac22df-0a90-405a-9b43-c580939431a5)

Attempted: proverif

Partial log (click to expand)
```
Use String.uppercase_ascii instead.
File "menu_interact.ml", line 666, characters 21-37:
Warning 3: deprecated: String.lowercase
Use String.lowercase_ascii instead.
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x9z7jblg8nxvlbw1w3akn0ac5yqb4cji-proverif-2.00/bin
patching script interpreter paths in /nix/store/x9z7jblg8nxvlbw1w3akn0ac5yqb4cji-proverif-2.00
/nix/store/x9z7jblg8nxvlbw1w3akn0ac5yqb4cji-proverif-2.00
```
