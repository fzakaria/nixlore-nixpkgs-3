From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2017.12.23 -> 2018.05.09
Date: Fri, 11 May 2018 06:43:50 +0000
Message-ID: <40316.c388275940@nixpkgs.nixlore.dev>
In-Reply-To: <40316@nixpkgs.nixlore.dev>
References: <40316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40316#issuecomment-388275940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40316&attempt_id=fa7ec357-273e-4f42-8b70-075631570c89)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 644 -t /nix/store/rgnc3c16baqx9xrf779axnck4y30jklk-wireless-regdb-2018.05.09//lib/crda/ regulatory.bin
install -m 644 -t /nix/store/rgnc3c16baqx9xrf779axnck4y30jklk-wireless-regdb-2018.05.09//lib/firmware regulatory.db regulatory.db.p7s
install -m 755 -d /nix/store/rgnc3c16baqx9xrf779axnck4y30jklk-wireless-regdb-2018.05.09//share/man//man5/
install -m 644 -t /nix/store/rgnc3c16baqx9xrf779axnck4y30jklk-wireless-regdb-2018.05.09//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
gzipping man pages under /nix/store/rgnc3c16baqx9xrf779axnck4y30jklk-wireless-regdb-2018.05.09/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgnc3c16baqx9xrf779axnck4y30jklk-wireless-regdb-2018.05.09/lib
patching script interpreter paths in /nix/store/rgnc3c16baqx9xrf779axnck4y30jklk-wireless-regdb-2018.05.09
/nix/store/rgnc3c16baqx9xrf779axnck4y30jklk-wireless-regdb-2018.05.09
```
