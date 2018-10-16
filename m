From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.94 -> 1.00.104
Date: Tue, 16 Oct 2018 06:00:00 +0000
Message-ID: <48520.c430111149@nixpkgs.nixlore.dev>
In-Reply-To: <48520@nixpkgs.nixlore.dev>
References: <48520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48520#issuecomment-430111149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48520&attempt_id=ba44314f-ff95-4d82-a7cb-507afddf03eb)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104/bin/tdspool
shrinking /nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104/lib/libsybdb.so.5.1.0
shrinking /nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104/lib/libct.so.4.0.0
gzipping man pages under /nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104/lib  /nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104/bin
patching script interpreter paths in /nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104
/nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104...
/nix/store/iv92hmadwl334bd7khp2saj4bwmmzrfy-freetds-1.00.104
```
