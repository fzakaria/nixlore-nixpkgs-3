From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_fwupd:_1.0.1_=E2=86=92_1.0.4?=
Date: Tue, 13 Feb 2018 17:42:04 +0000
Message-ID: <32751.c365345099@nixpkgs.nixlore.dev>
In-Reply-To: <32751@nixpkgs.nixlore.dev>
References: <32751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32751#issuecomment-365345099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32751&attempt_id=ee5a3f62-5fc8-40fa-9b9f-5f42783c34c9)

Partial log (click to expand)
```
shrinking /nix/store/8d6f41fw2yqcwn74daa8vd6ya40h30qj-fwupd-1.0.4/lib/fwupd-plugins-3/libfu_plugin_csr.so
shrinking /nix/store/8d6f41fw2yqcwn74daa8vd6ya40h30qj-fwupd-1.0.4/lib/libfwupd.so.2.0.0
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8d6f41fw2yqcwn74daa8vd6ya40h30qj-fwupd-1.0.4/lib  /nix/store/8d6f41fw2yqcwn74daa8vd6ya40h30qj-fwupd-1.0.4/libexec  /nix/store/8d6f41fw2yqcwn74daa8vd6ya40h30qj-fwupd-1.0.4/bin 
patching script interpreter paths in /nix/store/8d6f41fw2yqcwn74daa8vd6ya40h30qj-fwupd-1.0.4
checking for references to /tmp/nix-build-fwupd-1.0.4.drv-0 in /nix/store/8d6f41fw2yqcwn74daa8vd6ya40h30qj-fwupd-1.0.4...
/nix/store/dpbdn5kmfy9acg5x0kf5vpvgsp6rki4v-appstream-glib-0.7.6
/nix/store/s9hgjjb3id9wymbrcwrfmqx459k4lxbr-efivar-34
/nix/store/8d6f41fw2yqcwn74daa8vd6ya40h30qj-fwupd-1.0.4
/nix/store/n75ay4va22mw4g7bb364qzrfyj7bfcx4-gcab-1.1
```
