From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: fix missing include
Date: Mon, 26 Mar 2018 21:02:04 +0000
Message-ID: <37892.c376310480@nixpkgs.nixlore.dev>
In-Reply-To: <37892@nixpkgs.nixlore.dev>
References: <37892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37892#issuecomment-376310480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37892&attempt_id=041c248d-a4ee-4bcf-ba3e-d57893688bb0)

Attempted: virglrenderer, qemu_test

Partial log (click to expand)
```
[482/1461] Compiling C object 'src/journal/journal-client@sta/journal-file.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/nhsk0sjbx5cn02jprnbydc6ix5sxd1w0-systemd-238.drv' failed with exit code 1
cannot build derivation '/nix/store/97hspnd4i71myx2mcdl0k84b42xzzshw-dbus-1.10.24.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hqjp16ix3vhzkk1c4n2h64dd63nm0agb-libusb-1.0.22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cv54lzna5w3w7jx51na0f5h739q56ajw-libpulseaudio-11.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sw6yw1dlbvj0ckkibjaykv9s4yswflbg-usbredir-0.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4582zywr2jgvvhihpd2j7rp10m34nbgg-SDL2-2.0.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3c8ps1c1bsgswfmjmpkzpa5n0lsppaxh-qemu-host-cpu-only-for-vm-tests-2.11.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3c8ps1c1bsgswfmjmpkzpa5n0lsppaxh-qemu-host-cpu-only-for-vm-tests-2.11.1.drv' failed
```
