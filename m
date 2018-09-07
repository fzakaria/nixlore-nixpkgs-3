From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.10
Date: Fri, 07 Sep 2018 14:59:08 +0000
Message-ID: <46319.c419466819@nixpkgs.nixlore.dev>
In-Reply-To: <46319@nixpkgs.nixlore.dev>
References: <46319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46319#issuecomment-419466819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46319&attempt_id=5e207dbc-966a-49cc-8d89-3cab8375a613)

Attempted: sbcl

Partial log (click to expand)
```
 man /nix/store/aczdjh87zyxs0ipx775bivmf4k2fli88-sbcl-1.4.10/share/man/man1/sbcl.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aczdjh87zyxs0ipx775bivmf4k2fli88-sbcl-1.4.10
shrinking /nix/store/aczdjh87zyxs0ipx775bivmf4k2fli88-sbcl-1.4.10/bin/sbcl
gzipping man pages under /nix/store/aczdjh87zyxs0ipx775bivmf4k2fli88-sbcl-1.4.10/share/man/
/nix/store/aczdjh87zyxs0ipx775bivmf4k2fli88-sbcl-1.4.10
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aczdjh87zyxs0ipx775bivmf4k2fli88-sbcl-1.4.10/lib  /nix/store/aczdjh87zyxs0ipx775bivmf4k2fli88-sbcl-1.4.10/bin
patching script interpreter paths in /nix/store/aczdjh87zyxs0ipx775bivmf4k2fli88-sbcl-1.4.10
checking for references to /build in /nix/store/aczdjh87zyxs0ipx775bivmf4k2fli88-sbcl-1.4.10...
```
