From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2018.05.31 -> 2018.09.07
Date: Thu, 20 Sep 2018 08:52:34 +0000
Message-ID: <46942.c423099385@nixpkgs.nixlore.dev>
In-Reply-To: <46942@nixpkgs.nixlore.dev>
References: <46942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46942#issuecomment-423099385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46942&attempt_id=4d4845ca-285a-424e-979d-c393fc40531b)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 644 -t /nix/store/xxk52ca154plmkkx314qj6ql2sf72dir-wireless-regdb-2018.09.07//lib/crda/ regulatory.bin
install -m 644 -t /nix/store/xxk52ca154plmkkx314qj6ql2sf72dir-wireless-regdb-2018.09.07//lib/firmware regulatory.db regulatory.db.p7s
install -m 755 -d /nix/store/xxk52ca154plmkkx314qj6ql2sf72dir-wireless-regdb-2018.09.07//share/man//man5/
install -m 644 -t /nix/store/xxk52ca154plmkkx314qj6ql2sf72dir-wireless-regdb-2018.09.07//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
gzipping man pages under /nix/store/xxk52ca154plmkkx314qj6ql2sf72dir-wireless-regdb-2018.09.07/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xxk52ca154plmkkx314qj6ql2sf72dir-wireless-regdb-2018.09.07/lib
patching script interpreter paths in /nix/store/xxk52ca154plmkkx314qj6ql2sf72dir-wireless-regdb-2018.09.07
/nix/store/xxk52ca154plmkkx314qj6ql2sf72dir-wireless-regdb-2018.09.07
```
