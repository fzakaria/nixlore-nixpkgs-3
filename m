From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: 2.31.1 -> 2.32
Date: Mon, 26 Mar 2018 00:11:26 +0000
Message-ID: <37814.c376015203@nixpkgs.nixlore.dev>
In-Reply-To: <37814@nixpkgs.nixlore.dev>
References: <37814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37814#issuecomment-376015203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37814&attempt_id=44ab251c-cdac-441b-a9fe-13c50983b0b9)

Attempted: utillinux, utillinuxMinimal

Partial log (click to expand)
```
../src/shared/dissect-image.c:584:55: warning: ‘generic_rw’ may be used uninitialized in this function [-Wmaybe-uninitialized]
[172/1461] Compiling C object 'src/shared/systemd-shared-238@sta/dns-domain.c.o'.
[173/1461] Compiling C object 'src/libsystemd/systemd@sta/sd-netlink_rtnl-message.c.o'.
[174/1461] Compiling C object 'src/libsystemd/systemd@sta/sd-bus_bus-socket.c.o'.
[175/1461] Compiling C object 'src/login/logind-core@sta/logind-dbus.c.o'.
[176/1461] Compiling C object 'src/libsystemd/systemd@sta/sd-bus_sd-bus.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/gfwy9mxvbhfc7smv2fm26w2y81xhwl9x-systemd-238.drv' failed with exit code 1
cannot build derivation '/nix/store/9k9cxr7ch5h6qx7cys9xasw8ycz3d2xs-util-linux-2.32.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9k9cxr7ch5h6qx7cys9xasw8ycz3d2xs-util-linux-2.32.drv' failed
```
