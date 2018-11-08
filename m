From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Thu, 08 Nov 2018 20:56:48 +0000
Message-ID: <48803.c437152825@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-437152825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=8920b357-2ff4-4a39-bbfc-26187836096c)

Attempted: c-ares, libxml2, ncurses, openssl, perl, proot, zlib

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6s14vh4mlxvyp2kmd19rw13xsmbz4bff-proot-5.1.0/bin
patching script interpreter paths in /nix/store/6s14vh4mlxvyp2kmd19rw13xsmbz4bff-proot-5.1.0
checking for references to /build in /nix/store/6s14vh4mlxvyp2kmd19rw13xsmbz4bff-proot-5.1.0...
/nix/store/6mkaknm4k59rm54rr6gyi46m0gr17fpk-c-ares-1.14.0
/nix/store/sfvr5ib3yqyxj2vzr832in3dsihqsriy-libxml2-2.9.8-bin
/nix/store/wydzkhfm25cgbr1nfq28nqvgk0mk7518-ncurses-6.1
/nix/store/pz3zwqqdbdmnnbz0xqifnjdni0xh0bsi-openssl-1.0.2p-bin
/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0
/nix/store/6s14vh4mlxvyp2kmd19rw13xsmbz4bff-proot-5.1.0
/nix/store/x0aj2fsd3hskn1fckk3w4b8bl6mx8m1s-zlib-1.2.11
```
