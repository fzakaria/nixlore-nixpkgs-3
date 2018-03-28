From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.44.0_=E2=86=92_0.45.1?=
Date: Wed, 28 Mar 2018 06:28:58 +0000
Message-ID: <37935.c376776483@nixpkgs.nixlore.dev>
In-Reply-To: <37935@nixpkgs.nixlore.dev>
References: <37935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37935#issuecomment-376776483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37935&attempt_id=521bd73b-9a90-4dc2-8312-d785d0df9b28)

Attempted: systemd

Partial log (click to expand)
```
[604/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-dns-server.c.o'.
[605/1461] Compiling C object 'src/udev/udev-core@sta/.._libsystemd_sd-login_sd-login.c.o'.
[606/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-link.c.o'.
[607/1461] Compiling C object 'systemd-logind@exe/src_login_logind.c.o'.
[608/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-dns-transaction.c.o'.
[609/1461] Compiling C object 'systemd-resolve@exe/src_resolve_resolve-tool.c.o'.
[610/1461] Compiling C object 'systemctl@exe/src_systemctl_systemctl.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/cfrb7zjsh4k827ck1vr45r2glwi4dg53-systemd-238.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/cfrb7zjsh4k827ck1vr45r2glwi4dg53-systemd-238.drv' failed
```
