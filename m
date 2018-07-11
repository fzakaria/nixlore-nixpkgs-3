From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.8.1 -> 1.8.2
Date: Wed, 11 Jul 2018 11:55:58 +0000
Message-ID: <43340.c404142874@nixpkgs.nixlore.dev>
In-Reply-To: <43340@nixpkgs.nixlore.dev>
References: <43340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43340#issuecomment-404142874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43340&attempt_id=283a1e3e-54b6-4bd9-9fe9-a156d808302d)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j3kdk59qzvj4pwbx11m2qrn548s3j6vk-harfbuzz-icu-1.8.2-dev
shrinking /nix/store/j3kdk59qzvj4pwbx11m2qrn548s3j6vk-harfbuzz-icu-1.8.2-dev/bin/hb-ot-shape-closure
shrinking /nix/store/j3kdk59qzvj4pwbx11m2qrn548s3j6vk-harfbuzz-icu-1.8.2-dev/bin/hb-subset
shrinking /nix/store/j3kdk59qzvj4pwbx11m2qrn548s3j6vk-harfbuzz-icu-1.8.2-dev/bin/hb-shape
shrinking /nix/store/j3kdk59qzvj4pwbx11m2qrn548s3j6vk-harfbuzz-icu-1.8.2-dev/bin/hb-view
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j3kdk59qzvj4pwbx11m2qrn548s3j6vk-harfbuzz-icu-1.8.2-dev/lib  /nix/store/j3kdk59qzvj4pwbx11m2qrn548s3j6vk-harfbuzz-icu-1.8.2-dev/bin
patching script interpreter paths in /nix/store/j3kdk59qzvj4pwbx11m2qrn548s3j6vk-harfbuzz-icu-1.8.2-dev
checking for references to /build in /nix/store/j3kdk59qzvj4pwbx11m2qrn548s3j6vk-harfbuzz-icu-1.8.2-dev...
/nix/store/y265y1w56ncl51mhpdl1qidi0caw9zys-harfbuzz-icu-1.8.2
```
