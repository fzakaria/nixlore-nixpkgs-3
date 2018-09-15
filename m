From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx86emu: 2.0 -> 2.1
Date: Sat, 15 Sep 2018 00:16:46 +0000
Message-ID: <46624.c421515323@nixpkgs.nixlore.dev>
In-Reply-To: <46624@nixpkgs.nixlore.dev>
References: <46624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46624#issuecomment-421515323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46624&attempt_id=982198db-3f17-491d-b9a8-1a0c538e23d6)

Attempted: libx86emu, hwinfo

Partial log (click to expand)
```
shrinking /nix/store/vbsjrn812nq06al0amnj91aw7ciwm7cx-hwinfo-21.56/bin/mk_isdnhwdb
shrinking /nix/store/vbsjrn812nq06al0amnj91aw7ciwm7cx-hwinfo-21.56/lib/libhd.so.21.56
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbsjrn812nq06al0amnj91aw7ciwm7cx-hwinfo-21.56/lib  /nix/store/vbsjrn812nq06al0amnj91aw7ciwm7cx-hwinfo-21.56/bin
patching script interpreter paths in /nix/store/vbsjrn812nq06al0amnj91aw7ciwm7cx-hwinfo-21.56
/nix/store/vbsjrn812nq06al0amnj91aw7ciwm7cx-hwinfo-21.56/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/vbsjrn812nq06al0amnj91aw7ciwm7cx-hwinfo-21.56/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/vbsjrn812nq06al0amnj91aw7ciwm7cx-hwinfo-21.56...
/nix/store/73mnjzrzggia4ipi1hncfq294ymb874r-libx86emu-2.1
/nix/store/vbsjrn812nq06al0amnj91aw7ciwm7cx-hwinfo-21.56
```
