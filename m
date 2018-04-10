From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_librsvg:_2.42.2_=E2=86=92_2.42.3?=
Date: Tue, 10 Apr 2018 13:30:13 +0000
Message-ID: <38680.c380098469@nixpkgs.nixlore.dev>
In-Reply-To: <38680@nixpkgs.nixlore.dev>
References: <38680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38680#issuecomment-380098469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38680&attempt_id=46d49883-0210-493a-933a-b592b0f9e438)

Attempted: cairo, librsvg

Partial log (click to expand)
```
cannot build derivation '/nix/store/yvr97h87ipjq624d2qcyjify7ylr48wl-mesa-8.0.5.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/cvd9rq69liv8h4hxcl4d0cph8hx6nig0-gobject-introspection-1.56.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/1ivdxk4q9ik925x0mcqk3rjnigk1mz0j-libdevil-1.7.8.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/m7fb64gn41jpyasbw1c5n63lvldq2lhq-gdk-pixbuf-2.36.7.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/7rlh2dmxrzy6rl06v9lx5qz9ljx8c4pv-pango-1.40.14.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/p7c0nbv0qs3dqjanv0npjwwvjffwdfb0-graphviz-2.40.1.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/b2ws0qlj6ji2mh6mh6qp8b0ldzrzfr93-libgsf-1.14.42.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/zc2pbf7hh4jzp12fqlirh7m83gabbmfa-vala-0.38.4.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/qgkh5a12jbnx8bkh46cd3ja5qqrz8haz-librsvg-2.42.3.drv': 18 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8paafkkrcrzyqk7dd280q9hvq52q6bin-cairo-1.15.10.drv', '/nix/store/qgkh5a12jbnx8bkh46cd3ja5qqrz8haz-librsvg-2.42.3.drv' failed
```
