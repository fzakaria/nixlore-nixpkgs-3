From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.01.00 -> 18.02.00
Date: Wed, 14 Mar 2018 16:40:40 +0000
Message-ID: <36993.c373090343@nixpkgs.nixlore.dev>
In-Reply-To: <36993@nixpkgs.nixlore.dev>
References: <36993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36993#issuecomment-373090343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36993&attempt_id=762f4c95-5a53-4bb4-b4f7-5e5fb1d304e1)

Attempted: fwts

Partial log (click to expand)
```
shrinking /nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00/bin/fwts
shrinking /nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00/lib/fwts/libfwts.so.1.0.0
shrinking /nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00/lib/fwts/libfwtsiasl.so.1.0.0
gzipping man pages under /nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00/lib  /nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00/bin
patching script interpreter paths in /nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00
checking for references to /build in /nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00...
/nix/store/1rd1ykhq5phy59g3prq8pccyqkzg5cdr-fwts-18.02.00
```
