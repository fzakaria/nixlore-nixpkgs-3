From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180218 -> 0.0.20180304
Date: Mon, 12 Mar 2018 19:23:47 +0000
Message-ID: <36818.c372432968@nixpkgs.nixlore.dev>
In-Reply-To: <36818@nixpkgs.nixlore.dev>
References: <36818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36818#issuecomment-372432968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36818&attempt_id=2b061cd6-ba5a-4f0f-9a80-6ecfc9fedcd9)

Attempted: linuxPackages_4_9.wireguard, linuxPackages_xen_dom0_hardened.wireguard, wireguard, linuxPackages_latest_hardened.wireguard, linuxPackages_copperhead_hardened.wireguard, linuxPackages_xen_dom0.wireguard, linuxPackages_hardened.wireguard, linuxPackages_latest_xen_dom0.wireguard, linuxPackages_4_4.wireguard, linuxPackages_4_15.wireguard, linuxPackages_testing_bcachefs.wireguard, linuxPackages_latest_xen_dom0_hardened.wireguard, linuxPackages.wireguard

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages_samus_4_12.wireguard

Partial log (click to expand)
```
  LD [M]  fs/f2fs/f2fs.o
  LD [M]  fs/ceph/ceph.o
make[2]: *** [/build/bcachefs-4506cd5/Makefile:1018: fs] Error 2
make[2]: *** Waiting for unfinished jobs....
  AR      kernel/built-in.o
make[1]: *** [Makefile:146: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
builder for '/nix/store/dbfq43zrbd7qv24lmhwfa6xpv1qzw7f3-linux-4.15.2018.02.09.drv' failed with exit code 2
cannot build derivation '/nix/store/6hx6vcvszcypib8l134pbhnw4xbpykq0-wireguard-0.0.20180304.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6hx6vcvszcypib8l134pbhnw4xbpykq0-wireguard-0.0.20180304.drv' failed
```
