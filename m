From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librepcb-unstable: 2017-12-29 -> 2018-06-28
Date: Sat, 30 Jun 2018 11:55:17 +0000
Message-ID: <42786.c401536416@nixpkgs.nixlore.dev>
In-Reply-To: <42786@nixpkgs.nixlore.dev>
References: <42786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42786#issuecomment-401536416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42786&attempt_id=5e2cdfbc-dbc6-42d3-9a68-ec30a49831cc)

Attempted: librepcb

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/drma9m3ynl2027wj410f3cbz2sacxjcj-librepcb-20180628
shrinking /nix/store/drma9m3ynl2027wj410f3cbz2sacxjcj-librepcb-20180628/bin/librepcb
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/drma9m3ynl2027wj410f3cbz2sacxjcj-librepcb-20180628/bin
patching script interpreter paths in /nix/store/drma9m3ynl2027wj410f3cbz2sacxjcj-librepcb-20180628
checking for references to /build in /nix/store/drma9m3ynl2027wj410f3cbz2sacxjcj-librepcb-20180628...
postPatchMkspecs
postPatchMkspecs
/nix/store/drma9m3ynl2027wj410f3cbz2sacxjcj-librepcb-20180628
```
