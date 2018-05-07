From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: fix kbfs mount path check
Date: Mon, 07 May 2018 09:52:03 +0000
Message-ID: <40080.c387016377@nixpkgs.nixlore.dev>
In-Reply-To: <40080@nixpkgs.nixlore.dev>
References: <40080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40080#issuecomment-387016377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40080&attempt_id=f69b9622-d8db-4446-a6c5-bc45bf3e30cd)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mx8a42iva2fgj7abyv3gscvmwy1h264k-keybase-gui-1.0.44-20180223200436.9a9ccec79
shrinking /nix/store/mx8a42iva2fgj7abyv3gscvmwy1h264k-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libnode.so
shrinking /nix/store/mx8a42iva2fgj7abyv3gscvmwy1h264k-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libffmpeg.so
shrinking /nix/store/mx8a42iva2fgj7abyv3gscvmwy1h264k-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/Keybase
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mx8a42iva2fgj7abyv3gscvmwy1h264k-keybase-gui-1.0.44-20180223200436.9a9ccec79/bin
patching script interpreter paths in /nix/store/mx8a42iva2fgj7abyv3gscvmwy1h264k-keybase-gui-1.0.44-20180223200436.9a9ccec79
/nix/store/mx8a42iva2fgj7abyv3gscvmwy1h264k-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/mx8a42iva2fgj7abyv3gscvmwy1h264k-keybase-gui-1.0.44-20180223200436.9a9ccec79...
/nix/store/mx8a42iva2fgj7abyv3gscvmwy1h264k-keybase-gui-1.0.44-20180223200436.9a9ccec79
```
