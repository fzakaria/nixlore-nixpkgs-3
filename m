From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: patch broken go version check
Date: Fri, 23 Feb 2018 23:15:25 +0000
Message-ID: <35425.c368166201@nixpkgs.nixlore.dev>
In-Reply-To: <35425@nixpkgs.nixlore.dev>
References: <35425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35425#issuecomment-368166201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35425&attempt_id=e59b4403-e2e1-4ba8-a6a8-57de5f2a072a)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/msga040q36p8qqaz4w7zgv1smbh45jp1-kubernetes-1.9.1-man
checking for references to /build in /nix/store/msga040q36p8qqaz4w7zgv1smbh45jp1-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hjdb5dcvhm4ryb1nsrdhva60cn84ib43-kubernetes-1.9.1-pause
shrinking /nix/store/hjdb5dcvhm4ryb1nsrdhva60cn84ib43-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hjdb5dcvhm4ryb1nsrdhva60cn84ib43-kubernetes-1.9.1-pause/bin
patching script interpreter paths in /nix/store/hjdb5dcvhm4ryb1nsrdhva60cn84ib43-kubernetes-1.9.1-pause
checking for references to /build in /nix/store/hjdb5dcvhm4ryb1nsrdhva60cn84ib43-kubernetes-1.9.1-pause...
/nix/store/layffb1y61f2k2nl8sh38v6vb69zaf9p-kubernetes-1.9.1
```
