From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.1.7 -> 4.1.8 (security)
Date: Tue, 27 Nov 2018 20:11:32 +0000
Message-ID: <51138.c442200224@nixpkgs.nixlore.dev>
In-Reply-To: <51138@nixpkgs.nixlore.dev>
References: <51138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51138#issuecomment-442200224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51138&attempt_id=dcb1e57f-622f-4f97-9215-91cf44660923)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8
shrinking /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8/bin/rec_control
shrinking /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8/sbin/pdns_recursor
gzipping man pages under /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8/bin  /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8/sbin
patching script interpreter paths in /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8
checking for references to /build in /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8...
moving /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8/sbin/* to /nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8/bin
/nix/store/pmagwnqcn5p6ywxamb85zig1sy5r0746-pdns-recursor-4.1.8
```
