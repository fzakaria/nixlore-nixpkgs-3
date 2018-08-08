From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.4 -> 0.1.6
Date: Wed, 08 Aug 2018 12:03:29 +0000
Message-ID: <44715.c411381749@nixpkgs.nixlore.dev>
In-Reply-To: <44715@nixpkgs.nixlore.dev>
References: <44715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44715#issuecomment-411381749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44715&attempt_id=19079dde-85cb-4a79-851d-65655b79327e)

Attempted: pony-stable

Partial log (click to expand)
```
Writing build/release/stable.o
Linking build/release/stable
installing
mkdir -p /nix/store/bls7ajv7fd1g58c6kirhxmx18pyxvaj3-pony-stable-0.1.6/bin
cp build/release/stable /nix/store/bls7ajv7fd1g58c6kirhxmx18pyxvaj3-pony-stable-0.1.6/bin
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bls7ajv7fd1g58c6kirhxmx18pyxvaj3-pony-stable-0.1.6/bin
patching script interpreter paths in /nix/store/bls7ajv7fd1g58c6kirhxmx18pyxvaj3-pony-stable-0.1.6
/nix/store/bls7ajv7fd1g58c6kirhxmx18pyxvaj3-pony-stable-0.1.6
```
