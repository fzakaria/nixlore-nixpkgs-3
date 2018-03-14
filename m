From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.54.3 -> 2.56.0
Date: Wed, 14 Mar 2018 17:12:57 +0000
Message-ID: <36994.c373102148@nixpkgs.nixlore.dev>
In-Reply-To: <36994@nixpkgs.nixlore.dev>
References: <36994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36994#issuecomment-373102148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36994&attempt_id=32e0f98e-aefe-4795-84ed-2457bf7afa7d)

Attempted: glib

Partial log (click to expand)
```
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aqqjq37ma80i9vyznl9kk1r37v5cb0l9-glib-2.56.0/lib
patching script interpreter paths in /nix/store/aqqjq37ma80i9vyznl9kk1r37v5cb0l9-glib-2.56.0
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9hn3jxgadsf3z94qayz90dg0hxzqqx6l-glib-2.56.0-dev/lib  /nix/store/9hn3jxgadsf3z94qayz90dg0hxzqqx6l-glib-2.56.0-dev/bin
patching script interpreter paths in /nix/store/9hn3jxgadsf3z94qayz90dg0hxzqqx6l-glib-2.56.0-dev
/nix/store/9hn3jxgadsf3z94qayz90dg0hxzqqx6l-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/bin/python" to "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/bin/python"
/nix/store/9hn3jxgadsf3z94qayz90dg0hxzqqx6l-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/nyki314f0fqq5yrbvrvbdz1bz1az2fh2-glib-2.56.0-devdoc
```
