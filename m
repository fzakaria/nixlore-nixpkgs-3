From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stfl: 0.22 -> 0.24
Date: Wed, 28 Feb 2018 17:35:20 +0000
Message-ID: <36035.c369318406@nixpkgs.nixlore.dev>
In-Reply-To: <36035@nixpkgs.nixlore.dev>
References: <36035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36035#issuecomment-369318406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36035&attempt_id=6d83ef48-5f4b-46ca-aa9b-ffc07799b4f2)

Partial log (click to expand)
```
install -m 644 libstfl.so.0.24 /nix/store/5g66417fh0xzkg8gmpi3f1sywq061mhg-stfl-0.24""/lib
ln -fs libstfl.so.0.24 /nix/store/5g66417fh0xzkg8gmpi3f1sywq061mhg-stfl-0.24""/lib/libstfl.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5g66417fh0xzkg8gmpi3f1sywq061mhg-stfl-0.24
shrinking /nix/store/5g66417fh0xzkg8gmpi3f1sywq061mhg-stfl-0.24/lib/libstfl.so.0.24
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5g66417fh0xzkg8gmpi3f1sywq061mhg-stfl-0.24/lib
patching script interpreter paths in /nix/store/5g66417fh0xzkg8gmpi3f1sywq061mhg-stfl-0.24
checking for references to /build in /nix/store/5g66417fh0xzkg8gmpi3f1sywq061mhg-stfl-0.24...
/nix/store/5g66417fh0xzkg8gmpi3f1sywq061mhg-stfl-0.24
```
