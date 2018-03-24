From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable desktop notifications for keybase-gui
Date: Sat, 24 Mar 2018 19:25:22 +0000
Message-ID: <37711.c375918340@nixpkgs.nixlore.dev>
In-Reply-To: <37711@nixpkgs.nixlore.dev>
References: <37711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37711#issuecomment-375918340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37711&attempt_id=eb7dbc0b-846f-456a-bdaf-6d0220fbb62b)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/w4p9mdcaxgqll0k597rxqfj2i4zaxk3y-keybase-gui-1.0.44-20180223200436.9a9ccec79
shrinking /nix/store/w4p9mdcaxgqll0k597rxqfj2i4zaxk3y-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libnode.so
shrinking /nix/store/w4p9mdcaxgqll0k597rxqfj2i4zaxk3y-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/Keybase
shrinking /nix/store/w4p9mdcaxgqll0k597rxqfj2i4zaxk3y-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libffmpeg.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4p9mdcaxgqll0k597rxqfj2i4zaxk3y-keybase-gui-1.0.44-20180223200436.9a9ccec79/bin
patching script interpreter paths in /nix/store/w4p9mdcaxgqll0k597rxqfj2i4zaxk3y-keybase-gui-1.0.44-20180223200436.9a9ccec79
/nix/store/w4p9mdcaxgqll0k597rxqfj2i4zaxk3y-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/w4p9mdcaxgqll0k597rxqfj2i4zaxk3y-keybase-gui-1.0.44-20180223200436.9a9ccec79...
/nix/store/w4p9mdcaxgqll0k597rxqfj2i4zaxk3y-keybase-gui-1.0.44-20180223200436.9a9ccec79
```
