From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: 1.0.21 -> 1.0.22
Date: Mon, 26 Mar 2018 02:34:38 +0000
Message-ID: <37824.c376029832@nixpkgs.nixlore.dev>
In-Reply-To: <37824@nixpkgs.nixlore.dev>
References: <37824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37824#issuecomment-376029832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37824&attempt_id=f99f5370-e4fb-44dc-8322-6ab231652462)

Attempted: libusb1

Partial log (click to expand)
```
[524/1461] Compiling C object 'src/core/core@sta/dbus.c.o'.
[525/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-dns-transaction.c.o'.
[526/1461] Compiling C object 'src/core/core@sta/mount.c.o'.
[527/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-bus.c.o'.
[528/1461] Compiling C object 'src/core/core@sta/cgroup.c.o'.
[529/1461] Compiling C object 'src/network/networkd-core@sta/networkd-link.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/nhsk0sjbx5cn02jprnbydc6ix5sxd1w0-systemd-238.drv' failed with exit code 1
cannot build derivation '/nix/store/hqjp16ix3vhzkk1c4n2h64dd63nm0agb-libusb-1.0.22.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hqjp16ix3vhzkk1c4n2h64dd63nm0agb-libusb-1.0.22.drv' failed
```
