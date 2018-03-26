From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_patch_to_make_LXC_work,_see_https://gi?= =?utf-8?q?thub.com/lxc/lxc/issue=E2=80=A6?=
Date: Mon, 26 Mar 2018 12:51:19 +0000
Message-ID: <37862.c376154505@nixpkgs.nixlore.dev>
In-Reply-To: <37862@nixpkgs.nixlore.dev>
References: <37862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37862#issuecomment-376154505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37862&attempt_id=828e6475-f5a2-4c48-9bbd-d1a97d679876)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/dbzlsrjwgj2d2vha3qgidw0x6kk49rqs-systemd-237-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dbzlsrjwgj2d2vha3qgidw0x6kk49rqs-systemd-237-man
checking for references to /build in /nix/store/dbzlsrjwgj2d2vha3qgidw0x6kk49rqs-systemd-237-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/glfxzkh0jwmjhaq6n7ypj2kq7hv3qsr5-systemd-237-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/glfxzkh0jwmjhaq6n7ypj2kq7hv3qsr5-systemd-237-dev/lib
patching script interpreter paths in /nix/store/glfxzkh0jwmjhaq6n7ypj2kq7hv3qsr5-systemd-237-dev
checking for references to /build in /nix/store/glfxzkh0jwmjhaq6n7ypj2kq7hv3qsr5-systemd-237-dev...
/nix/store/fs2fzbpql0c5z7p6xazws4c9qxnrk634-systemd-237
```
