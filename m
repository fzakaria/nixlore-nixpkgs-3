From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: do not contaminate dependent libtool-based projects with sqlite dependencies
Date: Tue, 29 May 2018 15:17:53 +0000
Message-ID: <41211.c392815972@nixpkgs.nixlore.dev>
In-Reply-To: <41211@nixpkgs.nixlore.dev>
References: <41211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41211#issuecomment-392815972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41211&attempt_id=6c564987-06c2-4295-a3c0-2abb2eb9a66c)

Attempted: sqlite

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/av3xx9k7lr8ipj9abz43046siy2m1843-sqlite-3.23.1.drv
waiting for locks or build slots...
/nix/store/8ivdv3j6kfjy3ql9aw9fpbmg88v3z36l-sqlite-3.23.1-bin
```
