From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: 1.1.0 -> 1.1.1
Date: Thu, 14 Jun 2018 14:00:02 +0000
Message-ID: <41995.c397306064@nixpkgs.nixlore.dev>
In-Reply-To: <41995@nixpkgs.nixlore.dev>
References: <41995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41995#issuecomment-397306064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41995&attempt_id=5aceacde-bfa7-45d0-97d5-f04f0c4aac7d)

Attempted: libnftnl

Partial log (click to expand)
```
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c -m 644 libnftnl.pc '/nix/store/7h4hnp6kn2934xil3svyjm38x3498gd9-libnftnl-1.1.1/lib/pkgconfig'
make[2]: Leaving directory '/build/libnftnl-1.1.1'
make[1]: Leaving directory '/build/libnftnl-1.1.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7h4hnp6kn2934xil3svyjm38x3498gd9-libnftnl-1.1.1
shrinking /nix/store/7h4hnp6kn2934xil3svyjm38x3498gd9-libnftnl-1.1.1/lib/libnftnl.so.7.3.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7h4hnp6kn2934xil3svyjm38x3498gd9-libnftnl-1.1.1/lib
patching script interpreter paths in /nix/store/7h4hnp6kn2934xil3svyjm38x3498gd9-libnftnl-1.1.1
checking for references to /build in /nix/store/7h4hnp6kn2934xil3svyjm38x3498gd9-libnftnl-1.1.1...
```
