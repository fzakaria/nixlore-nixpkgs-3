From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBC: 2.3.4 -> 2.3.5
Date: Wed, 28 Feb 2018 05:03:59 +0000
Message-ID: <36078.c369122669@nixpkgs.nixlore.dev>
In-Reply-To: <36078@nixpkgs.nixlore.dev>
References: <36078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36078#issuecomment-369122669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36078&attempt_id=8b3879a5-4441-4ae8-8e95-13fa00a0054f)

Partial log (click to expand)
```
shrinking /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5/bin/isql
shrinking /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5/bin/dltest
shrinking /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5/lib/libodbcinst.so.2.0.0
shrinking /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5/lib/libodbc.so.2.0.0
shrinking /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5/lib/libodbccr.so.2.0.0
gzipping man pages under /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5/lib  /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5/bin 
patching script interpreter paths in /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5
checking for references to /tmp/nix-build-unixODBC-2.3.5.drv-0 in /nix/store/vs2i1mz87r31icar1kp880wq81bk2wy5-unixODBC-2.3.5...
```
