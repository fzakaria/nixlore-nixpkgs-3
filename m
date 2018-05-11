From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2017.12.23 -> 2018.05.09
Date: Fri, 11 May 2018 06:44:21 +0000
Message-ID: <40316.c388276036@nixpkgs.nixlore.dev>
In-Reply-To: <40316@nixpkgs.nixlore.dev>
References: <40316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40316#issuecomment-388276036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40316&attempt_id=ab9ae95f-6b9a-493e-b284-2b28b5c3f101)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 755 -d /nix/store/qvkn8s76ghgzshgpgyxn7gqrrzvssk6f-wireless-regdb-2018.05.09//share/man//man5/
install -m 644 -t /nix/store/qvkn8s76ghgzshgpgyxn7gqrrzvssk6f-wireless-regdb-2018.05.09//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qvkn8s76ghgzshgpgyxn7gqrrzvssk6f-wireless-regdb-2018.05.09
gzipping man pages under /nix/store/qvkn8s76ghgzshgpgyxn7gqrrzvssk6f-wireless-regdb-2018.05.09/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qvkn8s76ghgzshgpgyxn7gqrrzvssk6f-wireless-regdb-2018.05.09/lib
patching script interpreter paths in /nix/store/qvkn8s76ghgzshgpgyxn7gqrrzvssk6f-wireless-regdb-2018.05.09
checking for references to /build in /nix/store/qvkn8s76ghgzshgpgyxn7gqrrzvssk6f-wireless-regdb-2018.05.09...
/nix/store/qvkn8s76ghgzshgpgyxn7gqrrzvssk6f-wireless-regdb-2018.05.09
```
