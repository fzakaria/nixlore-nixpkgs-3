From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-mopify: 1.5.17 -> 1.6.0
Date: Wed, 28 Feb 2018 04:17:39 +0000
Message-ID: <35851.c369116508@nixpkgs.nixlore.dev>
In-Reply-To: <35851@nixpkgs.nixlore.dev>
References: <35851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35851#issuecomment-369116508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35851&attempt_id=ec0e53e6-82df-4050-9508-c31d9569cde4)

Partial log (click to expand)
```
shrinking /nix/store/brppjm02cjk6xr0msck4vz8q5w25hi89-glib-networking-2.54.1/lib/gio/modules/libgiolibproxy.so
shrinking /nix/store/brppjm02cjk6xr0msck4vz8q5w25hi89-glib-networking-2.54.1/libexec/glib-pacrunner
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/brppjm02cjk6xr0msck4vz8q5w25hi89-glib-networking-2.54.1/lib  /nix/store/brppjm02cjk6xr0msck4vz8q5w25hi89-glib-networking-2.54.1/libexec
patching script interpreter paths in /nix/store/brppjm02cjk6xr0msck4vz8q5w25hi89-glib-networking-2.54.1
checking for references to /build in /nix/store/brppjm02cjk6xr0msck4vz8q5w25hi89-glib-networking-2.54.1...
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
cannot build derivation '/nix/store/1g1l4xvhpfznzgcqryd1k2dgbb1dw6h4-mopidy-2.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pgfdbsgh75yn71y1zjw5nx0s1cwpxgnx-Mopidy-Mopify-1.6.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pgfdbsgh75yn71y1zjw5nx0s1cwpxgnx-Mopidy-Mopify-1.6.1.drv' failed
```
