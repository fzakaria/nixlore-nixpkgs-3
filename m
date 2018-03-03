From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: 1.6.0 -> 1.7.1
Date: Sat, 03 Mar 2018 08:19:04 +0000
Message-ID: <36237.c370129803@nixpkgs.nixlore.dev>
In-Reply-To: <36237@nixpkgs.nixlore.dev>
References: <36237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36237#issuecomment-370129803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36237&attempt_id=58f93f43-8dd3-413a-ba43-cc2db51e3771)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8wiawy0ixmv1bckfzxzaqihvprl9cfsi-retroarch-bare-1.7.1
shrinking /nix/store/8wiawy0ixmv1bckfzxzaqihvprl9cfsi-retroarch-bare-1.7.1/bin/.retroarch-wrapped
gzipping man pages under /nix/store/8wiawy0ixmv1bckfzxzaqihvprl9cfsi-retroarch-bare-1.7.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8wiawy0ixmv1bckfzxzaqihvprl9cfsi-retroarch-bare-1.7.1/bin
patching script interpreter paths in /nix/store/8wiawy0ixmv1bckfzxzaqihvprl9cfsi-retroarch-bare-1.7.1
checking for references to /build in /nix/store/8wiawy0ixmv1bckfzxzaqihvprl9cfsi-retroarch-bare-1.7.1...
building '/nix/store/84l1wp993dpy731k3g296j96nxmzs7jx-retroarch-1.7.1.drv'...
/nix/store/4x537qc0ilwkk3swp8dnh50xgqlvh3zc-retroarch-1.7.1
```
