From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypi2nix: update to current git master
Date: Thu, 15 Mar 2018 18:43:56 +0000
Message-ID: <37135.c373482698@nixpkgs.nixlore.dev>
In-Reply-To: <37135@nixpkgs.nixlore.dev>
References: <37135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37135#issuecomment-373482698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37135&attempt_id=b223a7f7-85dd-4dd3-b604-651d0df663b9)

Attempted: pypi2nix

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7vy4w6b42261y6v741nh1k5jbmgn0ay3-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vy4w6b42261y6v741nh1k5jbmgn0ay3-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d/bin
patching script interpreter paths in /nix/store/7vy4w6b42261y6v741nh1k5jbmgn0ay3-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d
/nix/store/7vy4w6b42261y6v741nh1k5jbmgn0ay3-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d/pkgs/requests/packages/chardet/chardetect.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/7vy4w6b42261y6v741nh1k5jbmgn0ay3-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d...
/nix/store/7vy4w6b42261y6v741nh1k5jbmgn0ay3-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d
```
