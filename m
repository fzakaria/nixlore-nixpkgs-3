From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.172 -> 0.173
Date: Wed, 04 Jul 2018 21:17:13 +0000
Message-ID: <43031.c402560553@nixpkgs.nixlore.dev>
In-Reply-To: <43031@nixpkgs.nixlore.dev>
References: <43031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43031#issuecomment-402560553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43031&attempt_id=9c491f24-d053-4504-a286-61c0e42a8eaf)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173/lib/elfutils/libebl_i386-0.173.so
shrinking /nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173/lib/libasm-0.173.so
shrinking /nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173/lib/libdw-0.173.so
shrinking /nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173/lib/libelf-0.173.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173/lib  /nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173/bin
patching script interpreter paths in /nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173
/nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173...
/nix/store/nyva4klgza8crx9yqbmg4ylvxifcvhv7-elfutils-0.173
```
