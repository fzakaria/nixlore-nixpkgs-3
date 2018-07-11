From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: 2.5.4 -> 2.6.0
Date: Wed, 11 Jul 2018 03:24:42 +0000
Message-ID: <43314.c404032999@nixpkgs.nixlore.dev>
In-Reply-To: <43314@nixpkgs.nixlore.dev>
References: <43314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43314#issuecomment-404032999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43314&attempt_id=2d517dcf-b229-498a-829d-11e3cdb4d0c4)

Attempted: yices

Partial log (click to expand)
```
shrinking /nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0/bin/yices
shrinking /nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0/bin/yices-sat
shrinking /nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0/bin/yices-smt
shrinking /nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0/bin/yices-smt2
shrinking /nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0/lib/libyices.so.2.6.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0/lib  /nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0/bin 
patching script interpreter paths in /nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0
checking for references to /tmp/nix-build-yices-2.6.0.drv-0 in /nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0...
/nix/store/a5fkr1issxfnzb96ixv2rv7h4s25zhkd-yices-2.6.0
```
