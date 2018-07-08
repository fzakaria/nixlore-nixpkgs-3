From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 07:37:25 +0000
Message-ID: <43193.c403269110@nixpkgs.nixlore.dev>
In-Reply-To: <43193@nixpkgs.nixlore.dev>
References: <43193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43193#issuecomment-403269110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43193&attempt_id=d79cc592-cfaf-40b0-9418-77951b31a1ff)

Attempted: mate.libmatekbd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zds06l8yljwcq9h0bzpjkaqap3j8k3yn-libmatekbd-1.21.0
shrinking /nix/store/zds06l8yljwcq9h0bzpjkaqap3j8k3yn-libmatekbd-1.21.0/lib/libmatekbdui.so.4.2.0
shrinking /nix/store/zds06l8yljwcq9h0bzpjkaqap3j8k3yn-libmatekbd-1.21.0/lib/libmatekbd.so.4.2.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zds06l8yljwcq9h0bzpjkaqap3j8k3yn-libmatekbd-1.21.0/lib
patching script interpreter paths in /nix/store/zds06l8yljwcq9h0bzpjkaqap3j8k3yn-libmatekbd-1.21.0
checking for references to /build in /nix/store/zds06l8yljwcq9h0bzpjkaqap3j8k3yn-libmatekbd-1.21.0...
/nix/store/zds06l8yljwcq9h0bzpjkaqap3j8k3yn-libmatekbd-1.21.0
```
