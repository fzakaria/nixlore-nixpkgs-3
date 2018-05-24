From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: fix wrapping of openbox-xdg-autostart
Date: Thu, 24 May 2018 00:27:15 +0000
Message-ID: <41006.c391545621@nixpkgs.nixlore.dev>
In-Reply-To: <41006@nixpkgs.nixlore.dev>
References: <41006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41006#issuecomment-391545621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41006&attempt_id=4700949d-8c98-4f32-8135-a8bfb28767d5)

Attempted: openbox

Partial log (click to expand)
```
gzipping man pages under /nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1/lib  /nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1/libexec  /nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1/bin
patching script interpreter paths in /nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1
/nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1/libexec/openbox-autostart: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1/bin/.openbox-kde-session-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1/bin/.openbox-gnome-session-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1/bin/.openbox-session-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1...
/nix/store/qfy4l6mpm2kiixrgrp0bfp0l6sam86nj-openbox-3.6.1
```
