From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sec: 2.7.12 -> 2.8.0
Date: Thu, 06 Sep 2018 20:18:33 +0000
Message-ID: <46199.c419227357@nixpkgs.nixlore.dev>
In-Reply-To: <46199@nixpkgs.nixlore.dev>
References: <46199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46199#issuecomment-419227357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46199&attempt_id=975b96db-a3fe-4845-9b88-e15e43c5f529)

Attempted: sec

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ygl447fkplbvrrfh5bv7kf1ayqaglkpw-sec-2.8.0
gzipping man pages under /nix/store/ygl447fkplbvrrfh5bv7kf1ayqaglkpw-sec-2.8.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ygl447fkplbvrrfh5bv7kf1ayqaglkpw-sec-2.8.0/bin
patching script interpreter paths in /nix/store/ygl447fkplbvrrfh5bv7kf1ayqaglkpw-sec-2.8.0
/nix/store/ygl447fkplbvrrfh5bv7kf1ayqaglkpw-sec-2.8.0/bin/sec: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/ygl447fkplbvrrfh5bv7kf1ayqaglkpw-sec-2.8.0...
/nix/store/ygl447fkplbvrrfh5bv7kf1ayqaglkpw-sec-2.8.0
```
