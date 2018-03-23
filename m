From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use stable tree
Date: Fri, 23 Mar 2018 11:18:29 +0000
Message-ID: <37692.c375627644@nixpkgs.nixlore.dev>
In-Reply-To: <37692@nixpkgs.nixlore.dev>
References: <37692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37692#issuecomment-375627644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37692&attempt_id=d50dfb21-4a18-4407-ad4b-0ccb91eb7588)

Attempted: systemd

Partial log (click to expand)
```
[601/1461] Compiling C object 'systemd-coredump@exe/src_coredump_coredump.c.o'.
[602/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-dns-scope.c.o'.
[603/1461] Compiling C object 'systemd-resolved@exe/src_resolve_resolved-manager.c.o'.
[604/1461] Compiling C object 'loginctl@exe/src_login_loginctl.c.o'.
[605/1461] Compiling C object 'systemd-resolve@exe/src_resolve_resolve-tool.c.o'.
[606/1461] Compiling C object 'machinectl@exe/src_machine_machinectl.c.o'.
[607/1461] Compiling C object 'systemctl@exe/src_systemctl_systemctl.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/0cdrggb66j4h3nmljzxbcsfhd2448kq0-systemd-238.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/0cdrggb66j4h3nmljzxbcsfhd2448kq0-systemd-238.drv' failed
```
