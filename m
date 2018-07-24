From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.24.0 -> 0.24.2
Date: Tue, 24 Jul 2018 20:54:01 +0000
Message-ID: <44054.c407548578@nixpkgs.nixlore.dev>
In-Reply-To: <44054@nixpkgs.nixlore.dev>
References: <44054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44054#issuecomment-407548578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44054&attempt_id=9a18696e-4a02-40b6-9d5b-cf8207fc20cc)

Attempted: pony-stable

Partial log (click to expand)
```
Writing build/release/stable.o
Linking build/release/stable
installing
mkdir -p /nix/store/1wi8z0f0j2cr6jpl6a38m1gd5xkrpvsx-pony-stable-0.1.4/bin
cp build/release/stable /nix/store/1wi8z0f0j2cr6jpl6a38m1gd5xkrpvsx-pony-stable-0.1.4/bin
post-installation fixup
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1wi8z0f0j2cr6jpl6a38m1gd5xkrpvsx-pony-stable-0.1.4/bin
patching script interpreter paths in /nix/store/1wi8z0f0j2cr6jpl6a38m1gd5xkrpvsx-pony-stable-0.1.4
/nix/store/1wi8z0f0j2cr6jpl6a38m1gd5xkrpvsx-pony-stable-0.1.4
```
