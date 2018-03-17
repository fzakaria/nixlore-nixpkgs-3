From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spass: make gcc dependency explicit
Date: Sat, 17 Mar 2018 15:26:31 +0000
Message-ID: <37165.c373928495@nixpkgs.nixlore.dev>
In-Reply-To: <37165@nixpkgs.nixlore.dev>
References: <37165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37165#issuecomment-373928495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37165&attempt_id=982f4e68-bd11-455b-baa1-2492bd331b9b)

Attempted: spass

Partial log (click to expand)
```
shrinking /nix/store/gcxyl3cnf3ghvbrr349rmk372bk2p13k-spass-3.9/bin/FLOTTER
shrinking /nix/store/gcxyl3cnf3ghvbrr349rmk372bk2p13k-spass-3.9/bin/dfg2otter
shrinking /nix/store/gcxyl3cnf3ghvbrr349rmk372bk2p13k-spass-3.9/bin/prolog2dfg
shrinking /nix/store/gcxyl3cnf3ghvbrr349rmk372bk2p13k-spass-3.9/bin/SPASS
shrinking /nix/store/gcxyl3cnf3ghvbrr349rmk372bk2p13k-spass-3.9/bin/pgen
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gcxyl3cnf3ghvbrr349rmk372bk2p13k-spass-3.9/bin
patching script interpreter paths in /nix/store/gcxyl3cnf3ghvbrr349rmk372bk2p13k-spass-3.9
checking for references to /build in /nix/store/gcxyl3cnf3ghvbrr349rmk372bk2p13k-spass-3.9...
/nix/store/gcxyl3cnf3ghvbrr349rmk372bk2p13k-spass-3.9
```
