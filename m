From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaks: 20170101.0 -> 20181104.0
Date: Thu, 08 Nov 2018 20:20:21 +0000
Message-ID: <49936.c437141847@nixpkgs.nixlore.dev>
In-Reply-To: <49936@nixpkgs.nixlore.dev>
References: <49936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49936#issuecomment-437141847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49936&attempt_id=dacfe1f9-ae46-4ec1-a6ee-fee25dff97c1)

Attempted: swaks

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7xs3285b4zyi9pk3n7ipdi9i0n5qjsc2-swaks-20181104.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xs3285b4zyi9pk3n7ipdi9i0n5qjsc2-swaks-20181104.0/bin
patching script interpreter paths in /nix/store/7xs3285b4zyi9pk3n7ipdi9i0n5qjsc2-swaks-20181104.0
/nix/store/7xs3285b4zyi9pk3n7ipdi9i0n5qjsc2-swaks-20181104.0/bin/.swaks-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/7xs3285b4zyi9pk3n7ipdi9i0n5qjsc2-swaks-20181104.0...
/nix/store/7xs3285b4zyi9pk3n7ipdi9i0n5qjsc2-swaks-20181104.0
```
