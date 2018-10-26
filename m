From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2018.09.07 -> 2018.10.24
Date: Fri, 26 Oct 2018 05:39:23 +0000
Message-ID: <49131.c433292421@nixpkgs.nixlore.dev>
In-Reply-To: <49131@nixpkgs.nixlore.dev>
References: <49131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49131#issuecomment-433292421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49131&attempt_id=4fb936a2-1b50-42d1-905a-bfa56a88ee28)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 644 -t /nix/store/1kh2m0f9d3zyfki0i7sihw51as1gj4xk-wireless-regdb-2018.10.24//lib/crda/ regulatory.bin
install -m 644 -t /nix/store/1kh2m0f9d3zyfki0i7sihw51as1gj4xk-wireless-regdb-2018.10.24//lib/firmware regulatory.db regulatory.db.p7s
install -m 755 -d /nix/store/1kh2m0f9d3zyfki0i7sihw51as1gj4xk-wireless-regdb-2018.10.24//share/man//man5/
install -m 644 -t /nix/store/1kh2m0f9d3zyfki0i7sihw51as1gj4xk-wireless-regdb-2018.10.24//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
gzipping man pages under /nix/store/1kh2m0f9d3zyfki0i7sihw51as1gj4xk-wireless-regdb-2018.10.24/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1kh2m0f9d3zyfki0i7sihw51as1gj4xk-wireless-regdb-2018.10.24/lib
patching script interpreter paths in /nix/store/1kh2m0f9d3zyfki0i7sihw51as1gj4xk-wireless-regdb-2018.10.24
/nix/store/1kh2m0f9d3zyfki0i7sihw51as1gj4xk-wireless-regdb-2018.10.24
```
