From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.14.0 -> 3.14.2
Date: Fri, 23 Mar 2018 01:52:48 +0000
Message-ID: <37678.c375514148@nixpkgs.nixlore.dev>
In-Reply-To: <37678@nixpkgs.nixlore.dev>
References: <37678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37678#issuecomment-375514148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37678&attempt_id=3e394b71-8bf6-47c3-9f71-092112dcc7b5)

Attempted: mopidy-iris

Partial log (click to expand)
```
shrinking /nix/store/ywycbpvknlb925isf5dk8r4dzji4jsg1-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywycbpvknlb925isf5dk8r4dzji4jsg1-glib-networking-2.56.0/lib  /nix/store/ywycbpvknlb925isf5dk8r4dzji4jsg1-glib-networking-2.56.0/libexec
patching script interpreter paths in /nix/store/ywycbpvknlb925isf5dk8r4dzji4jsg1-glib-networking-2.56.0
checking for references to /build in /nix/store/ywycbpvknlb925isf5dk8r4dzji4jsg1-glib-networking-2.56.0...
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
cannot build derivation '/nix/store/x5ma7c2mjcrdx8hiliki06cclsjbz2yk-mopidy-2.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6bidwxglr7sq9g2r4k9nvw2iqm97qy2l-mopidy-local-images-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y306llmskk6zyi4yjdfh04l8qaxy5csh-Mopidy-Iris-3.14.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y306llmskk6zyi4yjdfh04l8qaxy5csh-Mopidy-Iris-3.14.2.drv' failed
```
