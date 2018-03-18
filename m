From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] x11idle: update version, repository
Date: Sun, 18 Mar 2018 11:28:08 +0000
Message-ID: <35676.c373990710@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676#issuecomment-373990710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35676&attempt_id=b31f6cb2-cfe5-4d0a-aabb-487d902bbd10)

Attempted: x11idle

Partial log (click to expand)
```
 * [new tag]         2.1        -> 2.1
 * [new tag]         2.2        -> 2.2
 * [new tag]         2.3        -> 2.3
 * [new tag]         2.4        -> 2.4
 * [new tag]         2.5        -> 2.5
Switched to a new branch 'fetchgit'
removing `.git'...
fixed-output derivation produced path '/nix/store/8dq9w0l6jcvms7ay9mgd23pc2q468w0i-org-mode-e445894' with sha256 hash '05q78z2kjj86whxcff32c5iqdcivjmbnyg6jv9k2wjj68arafpbc' instead of the expected hash '1pdxn73pdb9fhch7nsr97n8vwbbw5xd47zjxlkxyqcrrc5plx978'
cannot build derivation '/nix/store/0jwj2409pcjijfknwx0pz2y0h4w4pqb4-x11idle-unstable-2018-02-26.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0jwj2409pcjijfknwx0pz2y0h4w4pqb4-x11idle-unstable-2018-02-26.drv' failed
```
