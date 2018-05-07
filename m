From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: fix kbfs mount path check
Date: Mon, 07 May 2018 09:53:04 +0000
Message-ID: <40080.c387016595@nixpkgs.nixlore.dev>
In-Reply-To: <40080@nixpkgs.nixlore.dev>
References: <40080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40080#issuecomment-387016595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40080&attempt_id=963cc5d5-0a36-431f-afd5-dec371281e7f)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9vz09f6dxpshbx2ngi86ck2i89czm4kl-keybase-gui-1.0.44-20180223200436.9a9ccec79
shrinking /nix/store/9vz09f6dxpshbx2ngi86ck2i89czm4kl-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/Keybase
shrinking /nix/store/9vz09f6dxpshbx2ngi86ck2i89czm4kl-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libffmpeg.so
shrinking /nix/store/9vz09f6dxpshbx2ngi86ck2i89czm4kl-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libnode.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vz09f6dxpshbx2ngi86ck2i89czm4kl-keybase-gui-1.0.44-20180223200436.9a9ccec79/bin
patching script interpreter paths in /nix/store/9vz09f6dxpshbx2ngi86ck2i89czm4kl-keybase-gui-1.0.44-20180223200436.9a9ccec79
/nix/store/9vz09f6dxpshbx2ngi86ck2i89czm4kl-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/9vz09f6dxpshbx2ngi86ck2i89czm4kl-keybase-gui-1.0.44-20180223200436.9a9ccec79...
/nix/store/9vz09f6dxpshbx2ngi86ck2i89czm4kl-keybase-gui-1.0.44-20180223200436.9a9ccec79
```
