From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: fix darwin build
Date: Thu, 05 Jul 2018 08:30:52 +0000
Message-ID: <43062.c402646348@nixpkgs.nixlore.dev>
In-Reply-To: <43062@nixpkgs.nixlore.dev>
References: <43062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43062#issuecomment-402646348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43062&attempt_id=4c9bd197-c9c8-44ef-a8d1-39708db5c259)

Attempted: poppler_utils

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xf800nl1s8a8achj38vq40y7bqp2566g-poppler-utils-0.66.0/lib  /nix/store/xf800nl1s8a8achj38vq40y7bqp2566g-poppler-utils-0.66.0/bin
patching script interpreter paths in /nix/store/xf800nl1s8a8achj38vq40y7bqp2566g-poppler-utils-0.66.0
checking for references to /build in /nix/store/xf800nl1s8a8achj38vq40y7bqp2566g-poppler-utils-0.66.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/skjinnpcfmzacvrlk43zfbi36c8sasw6-poppler-utils-0.66.0-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/skjinnpcfmzacvrlk43zfbi36c8sasw6-poppler-utils-0.66.0-dev/lib
patching script interpreter paths in /nix/store/skjinnpcfmzacvrlk43zfbi36c8sasw6-poppler-utils-0.66.0-dev
checking for references to /build in /nix/store/skjinnpcfmzacvrlk43zfbi36c8sasw6-poppler-utils-0.66.0-dev...
/nix/store/xf800nl1s8a8achj38vq40y7bqp2566g-poppler-utils-0.66.0
```
