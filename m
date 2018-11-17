From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sat, 17 Nov 2018 22:15:41 +0000
Message-ID: <50527.c439651499@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439651499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=21d61028-81e0-4ac7-aec2-fc52058c500f)

Attempted: glib, ninja

Partial log (click to expand)
```
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cayd6cjsjsv745w5xia2kxnvff5jn8lx-glib-2.56.0-dev/lib  /nix/store/cayd6cjsjsv745w5xia2kxnvff5jn8lx-glib-2.56.0-dev/bin
patching script interpreter paths in /nix/store/cayd6cjsjsv745w5xia2kxnvff5jn8lx-glib-2.56.0-dev
/nix/store/cayd6cjsjsv745w5xia2kxnvff5jn8lx-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/qnp0bgn3icxrwcnnhz4pcjynxbcnxfv9-bash-4.4-p23/bin/sh"
/nix/store/cayd6cjsjsv745w5xia2kxnvff5jn8lx-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/47rm1s86gm284237b1gkv2kdq37jhb6j-python-2.7.15/bin/python" to "/nix/store/47rm1s86gm284237b1gkv2kdq37jhb6j-python-2.7.15/bin/python"
checking for references to /build/ in /nix/store/cayd6cjsjsv745w5xia2kxnvff5jn8lx-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gqk0ml9793dhv648wv25bx67rsjx9fl0-glib-2.56.0-devdoc
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gqk0ml9793dhv648wv25bx67rsjx9fl0-glib-2.56.0-devdoc
checking for references to /build/ in /nix/store/gqk0ml9793dhv648wv25bx67rsjx9fl0-glib-2.56.0-devdoc...
```
