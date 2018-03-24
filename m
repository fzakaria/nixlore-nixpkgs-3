From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable desktop notifications for keybase-gui
Date: Sat, 24 Mar 2018 19:25:40 +0000
Message-ID: <37711.c375918363@nixpkgs.nixlore.dev>
In-Reply-To: <37711@nixpkgs.nixlore.dev>
References: <37711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37711#issuecomment-375918363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37711&attempt_id=c3f456e9-9ffc-463b-bd4e-be26f20c385d)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nidkdzgn2fk2lvc24sqj5r2x36vhqn66-keybase-gui-1.0.44-20180223200436.9a9ccec79
shrinking /nix/store/nidkdzgn2fk2lvc24sqj5r2x36vhqn66-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libffmpeg.so
shrinking /nix/store/nidkdzgn2fk2lvc24sqj5r2x36vhqn66-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/Keybase
shrinking /nix/store/nidkdzgn2fk2lvc24sqj5r2x36vhqn66-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libnode.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nidkdzgn2fk2lvc24sqj5r2x36vhqn66-keybase-gui-1.0.44-20180223200436.9a9ccec79/bin
patching script interpreter paths in /nix/store/nidkdzgn2fk2lvc24sqj5r2x36vhqn66-keybase-gui-1.0.44-20180223200436.9a9ccec79
/nix/store/nidkdzgn2fk2lvc24sqj5r2x36vhqn66-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/nidkdzgn2fk2lvc24sqj5r2x36vhqn66-keybase-gui-1.0.44-20180223200436.9a9ccec79...
/nix/store/nidkdzgn2fk2lvc24sqj5r2x36vhqn66-keybase-gui-1.0.44-20180223200436.9a9ccec79
```
