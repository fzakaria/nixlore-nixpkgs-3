From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encfs: 1.9.2 -> 1.9.4
Date: Mon, 26 Feb 2018 06:47:04 +0000
Message-ID: <35634.c368405846@nixpkgs.nixlore.dev>
In-Reply-To: <35634@nixpkgs.nixlore.dev>
References: <35634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35634#issuecomment-368405846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35634&attempt_id=23a51741-2997-4e3d-8b1d-5d13f6d0cc94)

Partial log (click to expand)
```
shrinking /nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4/bin/encfsctl
shrinking /nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4/bin/encfs
shrinking /nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4/lib/libencfs.so.1.9.4
gzipping man pages under /nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4/lib  /nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4/bin
patching script interpreter paths in /nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4
/nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4/bin/encfssh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4...
/nix/store/3r1njg1mqsi50vdq5204prlqrj6220d6-encfs-1.9.4
```
