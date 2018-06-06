From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2018.05.09 -> 2018.05.31
Date: Wed, 06 Jun 2018 00:27:14 +0000
Message-ID: <41502.c394901907@nixpkgs.nixlore.dev>
In-Reply-To: <41502@nixpkgs.nixlore.dev>
References: <41502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41502#issuecomment-394901907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41502&attempt_id=9cc55a83-b44c-4738-b8cf-5cebda712b28)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 644 -t /nix/store/bw97ih00y41jbjf2zr6jjvkj23nswgkz-wireless-regdb-2018.05.31//lib/crda/ regulatory.bin
install -m 644 -t /nix/store/bw97ih00y41jbjf2zr6jjvkj23nswgkz-wireless-regdb-2018.05.31//lib/firmware regulatory.db regulatory.db.p7s
install -m 755 -d /nix/store/bw97ih00y41jbjf2zr6jjvkj23nswgkz-wireless-regdb-2018.05.31//share/man//man5/
install -m 644 -t /nix/store/bw97ih00y41jbjf2zr6jjvkj23nswgkz-wireless-regdb-2018.05.31//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
gzipping man pages under /nix/store/bw97ih00y41jbjf2zr6jjvkj23nswgkz-wireless-regdb-2018.05.31/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bw97ih00y41jbjf2zr6jjvkj23nswgkz-wireless-regdb-2018.05.31/lib
patching script interpreter paths in /nix/store/bw97ih00y41jbjf2zr6jjvkj23nswgkz-wireless-regdb-2018.05.31
/nix/store/bw97ih00y41jbjf2zr6jjvkj23nswgkz-wireless-regdb-2018.05.31
```
