From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: 0.4.1 -> 0.5.0
Date: Tue, 21 Aug 2018 09:35:44 +0000
Message-ID: <45425.c414614004@nixpkgs.nixlore.dev>
In-Reply-To: <45425@nixpkgs.nixlore.dev>
References: <45425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45425#issuecomment-414614004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45425&attempt_id=1948e1f6-9623-4f1b-83ed-1c8ab383cf36)

Attempted: bat

Partial log (click to expand)
```
remote: Total 15 (delta 4), reused 4 (delta 0), pack-reused 0
From https://github.com/jonschlinkert/sublime-monokai-extended
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
fixed-output derivation produced path '/nix/store/mzdhncm4p5x0lx93vdbl92kjbwmnprn8-source' with sha256 hash '0ms1hmv6qx15p47l07h7szwq0bgphhskc0xca2l641159h55r6dg' instead of the expected hash '12wpa9ph2dicz25h8v1nmip3cpbp5rrn2lgfl4g627v43v0g5g47'
copying path '/nix/store/918nnh90v4fxgygcnl7l88sbip96bsf1-rust_cargo-vendor-0.1.13' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/j9zha7hs53x22iq7n1gw16ydwriynk06-bat-0.5.0-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zvcwwgbnyzk5w5dz85gq4y321qyrn2dg-bat-0.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/zvcwwgbnyzk5w5dz85gq4y321qyrn2dg-bat-0.5.0.drv' failed
```
