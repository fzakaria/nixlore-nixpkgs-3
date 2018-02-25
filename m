From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 5.0.25 -> 5.0.35.1
Date: Sun, 25 Feb 2018 11:23:18 +0000
Message-ID: <35534.c368301356@nixpkgs.nixlore.dev>
In-Reply-To: <35534@nixpkgs.nixlore.dev>
References: <35534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35534#issuecomment-368301356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35534&attempt_id=80f7afbc-2faa-46a1-9a78-15a1fbe12f55)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8q894872vr92vdm2n673jdw1jyskp0qd-zotero-5.0.35.1-pkg/bin
patching script interpreter paths in /nix/store/8q894872vr92vdm2n673jdw1jyskp0qd-zotero-5.0.35.1-pkg
/nix/store/8q894872vr92vdm2n673jdw1jyskp0qd-zotero-5.0.35.1-pkg/data/zotero: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/8q894872vr92vdm2n673jdw1jyskp0qd-zotero-5.0.35.1-pkg/data/set_launcher_icon: interpreter directive changed from "/bin/bash -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -e"
/nix/store/8q894872vr92vdm2n673jdw1jyskp0qd-zotero-5.0.35.1-pkg/data/extensions/zoteroOpenOfficeIntegration@zotero.org/scripts/symlink_sdk: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/8q894872vr92vdm2n673jdw1jyskp0qd-zotero-5.0.35.1-pkg...
Wrapping program /nix/store/8q894872vr92vdm2n673jdw1jyskp0qd-zotero-5.0.35.1-pkg/bin/zotero
building '/nix/store/4c56wzhd2fn010m13g2vakx0phwf7rpi-zotero-5.0.35.1.drv'...
/nix/store/sz5rqx9gf04wcv60gx7pyc8c87sb74lb-zotero-5.0.35.1
```
