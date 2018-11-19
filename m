From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.9.0 -> 2.9.2
Date: Mon, 19 Nov 2018 22:44:05 +0000
Message-ID: <50798.c440069212@nixpkgs.nixlore.dev>
In-Reply-To: <50798@nixpkgs.nixlore.dev>
References: <50798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50798#issuecomment-440069212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50798&attempt_id=ee575b23-ed85-4599-b11a-f5dbeb2339e9)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2/bin/codes_count
shrinking /nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2/bin/codes_info
shrinking /nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2/lib/libeccodes_f90.so
shrinking /nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2/lib/libeccodes.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2/lib  /nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2/bin
patching script interpreter paths in /nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2
/nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2...
/nix/store/rx8piyd6axafasgmn1w2afiyi62x9b00-eccodes-2.9.2
```
