From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: 0.4.1 -> 0.5.0
Date: Tue, 21 Aug 2018 09:35:38 +0000
Message-ID: <45425.c414613966@nixpkgs.nixlore.dev>
In-Reply-To: <45425@nixpkgs.nixlore.dev>
References: <45425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45425#issuecomment-414613966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45425&attempt_id=0beb6cda-3542-49c1-9ccc-5e894a3bed67)

Attempted: bat

Partial log (click to expand)
```
remote: Compressing objects: 100% (14/14), done.
remote: Total 15 (delta 4), reused 4 (delta 0), pack-reused 0
From https://github.com/jonschlinkert/sublime-monokai-extended
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
fixed-output derivation produced path '/nix/store/mzdhncm4p5x0lx93vdbl92kjbwmnprn8-source' with sha256 hash '0ms1hmv6qx15p47l07h7szwq0bgphhskc0xca2l641159h55r6dg' instead of the expected hash '12wpa9ph2dicz25h8v1nmip3cpbp5rrn2lgfl4g627v43v0g5g47'
cannot build derivation '/nix/store/zd5ynmpdc9pggls2xyd5q6kflaxf1bvn-bat-0.5.0-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m608d8k89alndz3i2fn5jx2dqax7dj4a-bat-0.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/m608d8k89alndz3i2fn5jx2dqax7dj4a-bat-0.5.0.drv' failed
```
