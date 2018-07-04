From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.qterminal: 0.8.0 -> 0.9.0
Date: Wed, 04 Jul 2018 01:53:35 +0000
Message-ID: <42963.c402339963@nixpkgs.nixlore.dev>
In-Reply-To: <42963@nixpkgs.nixlore.dev>
References: <42963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42963#issuecomment-402339963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42963&attempt_id=734f87ee-ad8a-407c-a4cd-a40d9d4f41ea)

Attempted: lxqt.qterminal

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6k2wxds2l3mi4f73cvr48ln1cw4xij7z-qterminal-0.9.0
shrinking /nix/store/6k2wxds2l3mi4f73cvr48ln1cw4xij7z-qterminal-0.9.0/bin/qterminal
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6k2wxds2l3mi4f73cvr48ln1cw4xij7z-qterminal-0.9.0/bin
patching script interpreter paths in /nix/store/6k2wxds2l3mi4f73cvr48ln1cw4xij7z-qterminal-0.9.0
checking for references to /build in /nix/store/6k2wxds2l3mi4f73cvr48ln1cw4xij7z-qterminal-0.9.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/6k2wxds2l3mi4f73cvr48ln1cw4xij7z-qterminal-0.9.0
```
