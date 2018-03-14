From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.54.3 -> 2.56.0
Date: Wed, 14 Mar 2018 17:13:14 +0000
Message-ID: <36994.c373102237@nixpkgs.nixlore.dev>
In-Reply-To: <36994@nixpkgs.nixlore.dev>
References: <36994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36994#issuecomment-373102237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36994&attempt_id=df1bf64e-96dc-49e8-8c26-f568033933e5)

Attempted: glib

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/jckfyrnh60cm8gn55kq605dq0ll6s673-glib-2.56.0-dev/lib  /nix/store/jckfyrnh60cm8gn55kq605dq0ll6s673-glib-2.56.0-dev/bin
patching script interpreter paths in /nix/store/jckfyrnh60cm8gn55kq605dq0ll6s673-glib-2.56.0-dev
/nix/store/jckfyrnh60cm8gn55kq605dq0ll6s673-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/jckfyrnh60cm8gn55kq605dq0ll6s673-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
checking for references to /build in /nix/store/jckfyrnh60cm8gn55kq605dq0ll6s673-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/56fg1b0y3wjbjwy51wl9y2z0gdq4xd0z-glib-2.56.0-devdoc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/56fg1b0y3wjbjwy51wl9y2z0gdq4xd0z-glib-2.56.0-devdoc
checking for references to /build in /nix/store/56fg1b0y3wjbjwy51wl9y2z0gdq4xd0z-glib-2.56.0-devdoc...
/nix/store/2a7ch4dsmdy9zlazi87jcmhz4lvghp83-glib-2.56.0
```
