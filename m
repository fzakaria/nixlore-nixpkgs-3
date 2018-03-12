From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: 1.7 -> 1.8
Date: Mon, 12 Mar 2018 18:48:05 +0000
Message-ID: <36873.c372421865@nixpkgs.nixlore.dev>
In-Reply-To: <36873@nixpkgs.nixlore.dev>
References: <36873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36873#issuecomment-372421865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36873&attempt_id=f130d8d5-e280-4ff1-9d03-81fb8abcf094)

Attempted: bcal

Partial log (click to expand)
```
rm -f bcal.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9lmyk1d5bfx2bs95888q797a26mqznxv-bcal-1.8
shrinking /nix/store/9lmyk1d5bfx2bs95888q797a26mqznxv-bcal-1.8/bin/bcal
gzipping man pages under /nix/store/9lmyk1d5bfx2bs95888q797a26mqznxv-bcal-1.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9lmyk1d5bfx2bs95888q797a26mqznxv-bcal-1.8/bin
patching script interpreter paths in /nix/store/9lmyk1d5bfx2bs95888q797a26mqznxv-bcal-1.8
checking for references to /build in /nix/store/9lmyk1d5bfx2bs95888q797a26mqznxv-bcal-1.8...
/nix/store/9lmyk1d5bfx2bs95888q797a26mqznxv-bcal-1.8
```
