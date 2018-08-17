From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfssl: Add patch for stripping authkey whitespaces
Date: Fri, 17 Aug 2018 11:07:28 +0000
Message-ID: <45226.c413832748@nixpkgs.nixlore.dev>
In-Reply-To: <45226@nixpkgs.nixlore.dev>
References: <45226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45226#issuecomment-413832748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45226&attempt_id=672d0cbf-bb8c-4ee8-af25-7c4d27e987f5)

Attempted: cfssl

Partial log (click to expand)
```
shrinking /nix/store/j1022gd9c942lkyrhram8pm0cscwinjb-cfssl-1.3.2-bin/bin/cfssl
shrinking /nix/store/j1022gd9c942lkyrhram8pm0cscwinjb-cfssl-1.3.2-bin/bin/maclient
shrinking /nix/store/j1022gd9c942lkyrhram8pm0cscwinjb-cfssl-1.3.2-bin/bin/cfssl-scan
shrinking /nix/store/j1022gd9c942lkyrhram8pm0cscwinjb-cfssl-1.3.2-bin/bin/cfssljson
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j1022gd9c942lkyrhram8pm0cscwinjb-cfssl-1.3.2-bin/bin
patching script interpreter paths in /nix/store/j1022gd9c942lkyrhram8pm0cscwinjb-cfssl-1.3.2-bin
checking for references to /build in /nix/store/j1022gd9c942lkyrhram8pm0cscwinjb-cfssl-1.3.2-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/j1022gd9c942lkyrhram8pm0cscwinjb-cfssl-1.3.2-bin
```
