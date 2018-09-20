From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: 0.30 -> 0.31
Date: Thu, 20 Sep 2018 15:21:55 +0000
Message-ID: <46993.c423224538@nixpkgs.nixlore.dev>
In-Reply-To: <46993@nixpkgs.nixlore.dev>
References: <46993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46993#issuecomment-423224538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46993&attempt_id=4b056680-7ffa-4c49-8d40-45fb28112c5d)

Attempted: ncmpc

Partial log (click to expand)
```
Running custom install script '/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3.6m /nix/store/0wrv6cips8sfzk04ca67w6vlsgy4lb3z-meson-0.46.1/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=ncmpc'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mf57js2n48rjzdmwkin3qpr1w4m0lhy1-ncmpc-0.31
shrinking /nix/store/mf57js2n48rjzdmwkin3qpr1w4m0lhy1-ncmpc-0.31/bin/ncmpc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mf57js2n48rjzdmwkin3qpr1w4m0lhy1-ncmpc-0.31/bin
patching script interpreter paths in /nix/store/mf57js2n48rjzdmwkin3qpr1w4m0lhy1-ncmpc-0.31
checking for references to /build in /nix/store/mf57js2n48rjzdmwkin3qpr1w4m0lhy1-ncmpc-0.31...
/nix/store/mf57js2n48rjzdmwkin3qpr1w4m0lhy1-ncmpc-0.31
```
