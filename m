From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 238 -> 239
Date: Sat, 04 Aug 2018 14:35:09 +0000
Message-ID: <44451.c410453792@nixpkgs.nixlore.dev>
In-Reply-To: <44451@nixpkgs.nixlore.dev>
References: <44451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44451#issuecomment-410453792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44451&attempt_id=ac26f9a9-1e7a-4803-820d-8a491ef4ee13)

Attempted: systemd

Partial log (click to expand)
```
cannot build derivation '/nix/store/wp1sqd9zicjmnn98livpd2z6c48rrw90-libmicrohttpd-0.9.59.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/x2pzl19j76yg9ivsxhrp6i8cfc74kzi4-meson-0.46.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/6ibhg5gcz67r9r1xdn1r2armxndwfhiz-python3.6-lxml-4.2.3.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/8d51zvp8sdizmzspgvi9xxlx4x30s1yj-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/yc64gr5wb7180x217avlzrvcsr8w7s6s-python3-3.6.6-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/pr8s1yiypyv89gvb5k3pf8i6jgxlz740-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/f1ixb3i6zn1r4k5vxfh4xiwhhn9jg1x8-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/c7m1gr6d9973s021is1jc095hl8cgr6x-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/8r0ghrdydqxdc80g8fzycgrlzf448hvg-systemd-239.drv': 43 dependencies couldn't be built
error: build of '/nix/store/8r0ghrdydqxdc80g8fzycgrlzf448hvg-systemd-239.drv' failed
```
