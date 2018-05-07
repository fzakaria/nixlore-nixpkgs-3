From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libofx: 0.9.12 -> 0.9.13
Date: Mon, 07 May 2018 09:02:59 +0000
Message-ID: <40087.c387004340@nixpkgs.nixlore.dev>
In-Reply-To: <40087@nixpkgs.nixlore.dev>
References: <40087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40087#issuecomment-387004340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40087&attempt_id=0a3501a9-b71d-45b9-8a65-3510c634a8de)

Attempted: libofx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13
shrinking /nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13/bin/ofxdump
shrinking /nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13/bin/ofx2qif
shrinking /nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13/lib/libofx.so.7.0.2
gzipping man pages under /nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13/lib  /nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13/bin
patching script interpreter paths in /nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13
checking for references to /build in /nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13...
/nix/store/yyx5953fw8wrpkj5bi86kic0yws1srbf-libofx-0.9.13
```
