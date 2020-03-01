From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recursive: 1.030 -> 1.042
Date: Sun, 01 Mar 2020 16:44:43 +0000
Message-ID: <81419.c593117574@nixpkgs.nixlore.dev>
In-Reply-To: <81419@nixpkgs.nixlore.dev>
References: <81419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81419#issuecomment-593117574
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a random hash mismatch now even though the first build was fine.
```
hash mismatch in fixed-output derivation '/nix/store/pnlkrl7pclqqqy646l2lh8i9rwyljpr1-recursive-1.042':
  wanted: sha256-RIZW8+GioyYeEbogkqCDFPJ31w3vUfbnr+eTy0NoVd8=
  got:    sha256-SmMfto2fx4BCW4JHYm5zp+f2pPFrqC5FjS6Nxr/dmf0=
[0 built (1 failed)]
error: build of '/nix/store/gv36v6lxirvd5hwda57wfl9sk6grpbi2-recursive-1.042.drv' failed
```
