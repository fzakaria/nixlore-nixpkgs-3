From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnef: 1.4.15 -> 1.4.17
Date: Wed, 28 Feb 2018 17:51:18 +0000
Message-ID: <36060.c369323999@nixpkgs.nixlore.dev>
In-Reply-To: <36060@nixpkgs.nixlore.dev>
References: <36060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36060#issuecomment-369323999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36060&attempt_id=d2b79ad7-2f79-4694-b6e3-bcc931e2264d)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1p7scq6wvdclfwsj4pmixj9qgd5pnh7x-tnef-1.4.17
shrinking /nix/store/1p7scq6wvdclfwsj4pmixj9qgd5pnh7x-tnef-1.4.17/bin/tnef
gzipping man pages under /nix/store/1p7scq6wvdclfwsj4pmixj9qgd5pnh7x-tnef-1.4.17/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1p7scq6wvdclfwsj4pmixj9qgd5pnh7x-tnef-1.4.17/bin
patching script interpreter paths in /nix/store/1p7scq6wvdclfwsj4pmixj9qgd5pnh7x-tnef-1.4.17
checking for references to /build in /nix/store/1p7scq6wvdclfwsj4pmixj9qgd5pnh7x-tnef-1.4.17...
/nix/store/1p7scq6wvdclfwsj4pmixj9qgd5pnh7x-tnef-1.4.17
```
