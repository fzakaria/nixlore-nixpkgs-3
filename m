From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.2 -> 2.2.3
Date: Thu, 08 Mar 2018 15:15:49 +0000
Message-ID: <36508.c371517312@nixpkgs.nixlore.dev>
In-Reply-To: <36508@nixpkgs.nixlore.dev>
References: <36508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36508#issuecomment-371517312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36508&attempt_id=a64d0407-036e-414c-a1c6-436cab5eb88c)

Partial log (click to expand)
```
/nix/store/zwa643yj8xw3jfsv1x349qy7d2fbzdz3-coreutils-8.29/bin/install -m 444 mkdio.h /nix/store/1p4asa9ih3g79f37kwqzjrxi449l0qdh-discount-2.2.3/include
#/nix/store/zwa643yj8xw3jfsv1x349qy7d2fbzdz3-coreutils-8.29/bin/install -m 444 libmarkdown.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1p4asa9ih3g79f37kwqzjrxi449l0qdh-discount-2.2.3
shrinking /nix/store/1p4asa9ih3g79f37kwqzjrxi449l0qdh-discount-2.2.3/bin/markdown
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1p4asa9ih3g79f37kwqzjrxi449l0qdh-discount-2.2.3/lib  /nix/store/1p4asa9ih3g79f37kwqzjrxi449l0qdh-discount-2.2.3/bin
patching script interpreter paths in /nix/store/1p4asa9ih3g79f37kwqzjrxi449l0qdh-discount-2.2.3
checking for references to /build in /nix/store/1p4asa9ih3g79f37kwqzjrxi449l0qdh-discount-2.2.3...
/nix/store/1p4asa9ih3g79f37kwqzjrxi449l0qdh-discount-2.2.3
```
