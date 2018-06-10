From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Sun, 10 Jun 2018 23:49:20 +0000
Message-ID: <41723.c396091641@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-396091641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41723&attempt_id=4aff4b59-0ae5-47c1-b447-e7e2ac841aa3)

Attempted: gnome3.gnome-disk-utility

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3
shrinking /nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3/libexec/.gsd-disk-utility-notify-wrapped
shrinking /nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3/bin/.gnome-disk-image-mounter-wrapped
shrinking /nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3/bin/.gnome-disks-wrapped
gzipping man pages under /nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3/libexec  /nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3/bin
patching script interpreter paths in /nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3
checking for references to /build in /nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3...
/nix/store/v9alk5l04wdskcya65p615fs4ql597ag-gnome-disk-utility-3.28.3
```
