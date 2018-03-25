From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tirpc, zfs: fixups, support using tirpc w/zfs
Date: Sun, 25 Mar 2018 23:28:09 +0000
Message-ID: <37809.c376012539@nixpkgs.nixlore.dev>
In-Reply-To: <37809@nixpkgs.nixlore.dev>
References: <37809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37809#issuecomment-376012539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37809&attempt_id=2a08a389-3b51-4c48-9e6f-f9edcec174c5)

Attempted: zfs

Partial log (click to expand)
```
[505/1461] Compiling C object 'src/network/networkd-core@sta/networkd-lldp-tx.c.o'.
[506/1461] Compiling C object 'src/network/networkd-core@sta/networkd-dhcp4.c.o'.
[507/1461] Compiling C object 'src/core/core@sta/service.c.o'.
[508/1461] Compiling C object 'src/network/networkd-core@sta/netdev_wireguard.c.o'.
[509/1461] Compiling C object 'src/core/core@sta/manager.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/nhsk0sjbx5cn02jprnbydc6ix5sxd1w0-systemd-238.drv' failed with exit code 1
cannot build derivation '/nix/store/fy9jx9fyxil3p6cjnwsh5slvg6ik2qwd-util-linux-2.31.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ily6yab435mixm66m2i56g2ms2y5i3x2-zfs-user-0.7.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ily6yab435mixm66m2i56g2ms2y5i3x2-zfs-user-0.7.7.drv' failed
```
