From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] systemd: patch to build on musl
Date: Fri, 23 Mar 2018 23:53:07 +0000
Message-ID: <37715.c375827272@nixpkgs.nixlore.dev>
In-Reply-To: <37715@nixpkgs.nixlore.dev>
References: <37715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37715#issuecomment-375827272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37715&attempt_id=f44d10ac-b021-4c98-b5a7-062ad03f2408)

Attempted: systemd

Partial log (click to expand)
```
[498/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-link-bus.c.o'.
[499/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-bus.c.o'.
[500/1461] Compiling C object 'src/basic/basic@sta/strv.c.o'.
[501/1461] Compiling C object 'systemd-fstab-generator@exe/src_fstab-generator_fstab-generator.c.o'.
[502/1461] Compiling C object 'src/core/core@sta/swap.c.o'.
[503/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-dns-transaction.c.o'.
[504/1461] Compiling C object 'src/libsystemd/systemd@sta/sd-bus_bus-message.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/f123aq93kbd547i6l7i85imkayqd4gj3-systemd-238.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/f123aq93kbd547i6l7i85imkayqd4gj3-systemd-238.drv' failed
```
