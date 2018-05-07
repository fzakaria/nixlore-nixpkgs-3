From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: fix kbfs mount path check
Date: Mon, 07 May 2018 08:23:04 +0000
Message-ID: <40080.c386994670@nixpkgs.nixlore.dev>
In-Reply-To: <40080@nixpkgs.nixlore.dev>
References: <40080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40080#issuecomment-386994670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40080&attempt_id=fb62ae29-5839-4e38-800f-268ae3798e6f)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/c0pb37bcrs7v90rd11b0fi0rdci9szz2-keybase-gui-1.0.44-20180223200436.9a9ccec79
shrinking /nix/store/c0pb37bcrs7v90rd11b0fi0rdci9szz2-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libffmpeg.so
shrinking /nix/store/c0pb37bcrs7v90rd11b0fi0rdci9szz2-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libnode.so
shrinking /nix/store/c0pb37bcrs7v90rd11b0fi0rdci9szz2-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/Keybase
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c0pb37bcrs7v90rd11b0fi0rdci9szz2-keybase-gui-1.0.44-20180223200436.9a9ccec79/bin
patching script interpreter paths in /nix/store/c0pb37bcrs7v90rd11b0fi0rdci9szz2-keybase-gui-1.0.44-20180223200436.9a9ccec79
/nix/store/c0pb37bcrs7v90rd11b0fi0rdci9szz2-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/c0pb37bcrs7v90rd11b0fi0rdci9szz2-keybase-gui-1.0.44-20180223200436.9a9ccec79...
/nix/store/c0pb37bcrs7v90rd11b0fi0rdci9szz2-keybase-gui-1.0.44-20180223200436.9a9ccec79
```
