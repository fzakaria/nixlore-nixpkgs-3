From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: 10.7 -> 10.8.1
Date: Mon, 07 May 2018 10:28:28 +0000
Message-ID: <40101.c387024638@nixpkgs.nixlore.dev>
In-Reply-To: <40101@nixpkgs.nixlore.dev>
References: <40101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40101#issuecomment-387024638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40101&attempt_id=6e7022fb-2a1d-4239-a144-1c5177214b12)

Attempted: hiawatha

Partial log (click to expand)
```
-- Installing: /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/lib/hiawatha/libmbedcrypto.2.8.0.dylib
-- Installing: /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/lib/hiawatha/libmbedcrypto.1.dylib
-- Installing: /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/lib/hiawatha/libmbedcrypto.dylib
post-installation fixup
gzipping man pages under /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/lib  /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/bin  /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/sbin
patching script interpreter paths in /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1
moving /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/sbin/* to /nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1/bin
/nix/store/b01r0cb1b9hh9jkvjc7s98vqf6p4b9pi-hiawatha-10.8.1
```
