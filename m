From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Thu, 19 Apr 2018 17:36:33 +0000
Message-ID: <39125.c382819747@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-382819747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=eb3b9634-c9f7-4cd7-a767-931ab7d04753)

Attempted: saga, saga_2_3_2

Partial log (click to expand)
```
shrinking /nix/store/0p40mrx4fjvyvmiidwqvz7wsbwa86cg2-saga-6.3.0/lib/saga/libtin_tools.so
shrinking /nix/store/0p40mrx4fjvyvmiidwqvz7wsbwa86cg2-saga-6.3.0/lib/saga/libtin_viewer.so
shrinking /nix/store/0p40mrx4fjvyvmiidwqvz7wsbwa86cg2-saga-6.3.0/bin/saga_cmd
shrinking /nix/store/0p40mrx4fjvyvmiidwqvz7wsbwa86cg2-saga-6.3.0/bin/saga_gui
gzipping man pages under /nix/store/0p40mrx4fjvyvmiidwqvz7wsbwa86cg2-saga-6.3.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0p40mrx4fjvyvmiidwqvz7wsbwa86cg2-saga-6.3.0/lib  /nix/store/0p40mrx4fjvyvmiidwqvz7wsbwa86cg2-saga-6.3.0/bin
patching script interpreter paths in /nix/store/0p40mrx4fjvyvmiidwqvz7wsbwa86cg2-saga-6.3.0
checking for references to /build in /nix/store/0p40mrx4fjvyvmiidwqvz7wsbwa86cg2-saga-6.3.0...
[31;1merror:[0m build of '/nix/store/78rlbd7h7c7dlblax2330q7gp1l8zr7p-saga-2.3.2.drv' failed
```
