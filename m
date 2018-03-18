From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] x11idle: update version, repository
Date: Sun, 18 Mar 2018 14:21:58 +0000
Message-ID: <35676.c374003063@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676#issuecomment-374003063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35676&attempt_id=24930cb7-c4d1-431b-a632-bb8e6c8e9af2)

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
output path '/nix/store/0gnv0x139klnldpq2mwbcl21q47pyq72-org-mode-e445894' has r:sha256 hash '05q78z2kjj86whxcff32c5iqdcivjmbnyg6jv9k2wjj68arafpbc' when '1pdxn73pdb9fhch7nsr97n8vwbbw5xd47zjxlkxyqcrrc5plx978' was expected
cannot build derivation '/nix/store/m9n9w8gh3v4khsxrgli8adpsla7m6mrp-x11idle-unstable-2018-02-26.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m9n9w8gh3v4khsxrgli8adpsla7m6mrp-x11idle-unstable-2018-02-26.drv' failed
```
