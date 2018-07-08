From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtox: 1.15.0 -> 1.16.1
Date: Sun, 08 Jul 2018 13:18:22 +0000
Message-ID: <43220.c403287281@nixpkgs.nixlore.dev>
In-Reply-To: <43220@nixpkgs.nixlore.dev>
References: <43220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43220#issuecomment-403287281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43220&attempt_id=0cc00f9b-93d9-440d-947a-5739c100828e)

Attempted: libtoxcore, qtox

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hp52c08r725yff7a3ywlx3sqm3d7rm04-qtox-1.16.1
shrinking /nix/store/hp52c08r725yff7a3ywlx3sqm3d7rm04-qtox-1.16.1/bin/qtox
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hp52c08r725yff7a3ywlx3sqm3d7rm04-qtox-1.16.1/bin
patching script interpreter paths in /nix/store/hp52c08r725yff7a3ywlx3sqm3d7rm04-qtox-1.16.1
checking for references to /build in /nix/store/hp52c08r725yff7a3ywlx3sqm3d7rm04-qtox-1.16.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/f86jjq46m4nl6n97b7l9sp9wywvcg5c7-libtoxcore-0.2.3
/nix/store/hp52c08r725yff7a3ywlx3sqm3d7rm04-qtox-1.16.1
```
