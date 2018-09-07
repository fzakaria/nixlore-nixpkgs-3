From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20180318 -> 20180625
Date: Fri, 07 Sep 2018 00:20:45 +0000
Message-ID: <46241.c419281663@nixpkgs.nixlore.dev>
In-Reply-To: <46241@nixpkgs.nixlore.dev>
References: <46241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46241#issuecomment-419281663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46241&attempt_id=ce971fdf-5ef2-4809-91c7-9b816d857bde)

Attempted: mbuffer

Partial log (click to expand)
```
/nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -c -m 644 mbuffer.1 /nix/store/dg7lfnnl5d9crcl4343czqmvsxgnkiw8-mbuffer-20180625/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dg7lfnnl5d9crcl4343czqmvsxgnkiw8-mbuffer-20180625
shrinking /nix/store/dg7lfnnl5d9crcl4343czqmvsxgnkiw8-mbuffer-20180625/bin/mbuffer
gzipping man pages under /nix/store/dg7lfnnl5d9crcl4343czqmvsxgnkiw8-mbuffer-20180625/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dg7lfnnl5d9crcl4343czqmvsxgnkiw8-mbuffer-20180625/bin
patching script interpreter paths in /nix/store/dg7lfnnl5d9crcl4343czqmvsxgnkiw8-mbuffer-20180625
checking for references to /build in /nix/store/dg7lfnnl5d9crcl4343czqmvsxgnkiw8-mbuffer-20180625...
/nix/store/dg7lfnnl5d9crcl4343czqmvsxgnkiw8-mbuffer-20180625
```
