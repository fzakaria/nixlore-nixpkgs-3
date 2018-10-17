From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Let folks try xi-editor (`xi-core`) and various front-ends.
Date: Wed, 17 Oct 2018 18:58:02 +0000
Message-ID: <48593.c430748444@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593#issuecomment-430748444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48593&attempt_id=a6593ded-b3e1-44bd-bfff-67804872b649)

Attempted: kod, xi-core, xi-gtk

Partial log (click to expand)
```
For more information about this error, try `rustc --explain E0658`.
error: Could not compile `xi-rope`.
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/82vp5n2bh2kbzjmnhj03y3fn078vwnnh-xi-core-2018-10-16.drv' failed with exit code 101
cannot build derivation '/nix/store/vy4s39wzan9gcssb0qigq6jggg46hlcs-wrapXiFrontend.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1sc8qdwg4a6s7h9d6yfx9czr1fiyipyr-wrapXiFrontend-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w6dgbl5sappdal0sfgsqwcnbvdfyq8wx-kod-unstable-2018-10-16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ivayf9rs7sx6j5kpir86jfhxp2w0wh33-xi-gtk-2018-07-30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/82vp5n2bh2kbzjmnhj03y3fn078vwnnh-xi-core-2018-10-16.drv', '/nix/store/ivayf9rs7sx6j5kpir86jfhxp2w0wh33-xi-gtk-2018-07-30.drv', '/nix/store/w6dgbl5sappdal0sfgsqwcnbvdfyq8wx-kod-unstable-2018-10-16.drv' failed
```
