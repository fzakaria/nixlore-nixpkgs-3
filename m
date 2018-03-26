From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: -Wno-error
Date: Mon, 26 Mar 2018 20:41:28 +0000
Message-ID: <37891.c376304562@nixpkgs.nixlore.dev>
In-Reply-To: <37891@nixpkgs.nixlore.dev>
References: <37891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37891#issuecomment-376304562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37891&attempt_id=44fc4bfd-4613-4ec5-9f7f-f797cdd2b30f)

Attempted: usbredir

Partial log (click to expand)
```
[367/1461] Compiling C object 'journalctl@exe/src_journal_journalctl.c.o'.
[368/1461] Compiling C object 'src/journal/journal-client@sta/sd-journal.c.o'.
[369/1461] Compiling C object 'src/login/logind-core@sta/logind-dbus.c.o'.
[370/1461] Compiling C object 'src/journal/journal-client@sta/journal-file.c.o'.
[371/1461] Compiling C object 'src/libsystemd/systemd@sta/sd-bus_bus-message.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/nhsk0sjbx5cn02jprnbydc6ix5sxd1w0-systemd-238.drv' failed with exit code 1
cannot build derivation '/nix/store/hqjp16ix3vhzkk1c4n2h64dd63nm0agb-libusb-1.0.22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g1dmb50j0xa23rhvm8xxfsbmywlyfyhg-usbredir-0.7.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g1dmb50j0xa23rhvm8xxfsbmywlyfyhg-usbredir-0.7.1.drv' failed
```
