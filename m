From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Wed, 28 Mar 2018 11:04:57 +0000
Message-ID: <36469.c376848077@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469#issuecomment-376848077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36469&attempt_id=a78e5dc6-24b3-42e5-b890-0aa140e6537c)

Attempted: vala_0_38

Partial log (click to expand)
```
cannot build derivation '/nix/store/7q04y2349zli3id1jjf7wci2cs72xg40-cairo-1.14.10.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/hmchn7qr72dmi4dz3qjxxgx62wijjr91-absolute_gir_path.patch.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cs40da80dylpvfg25kd8rm6frxack79c-harfbuzz-1.7.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/21ncr0z577rd30avipklk006832h9rcd-mesa-8.0.5.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/id9xkvyw5wqg837wsh7hg71jg4864r1y-gobject-introspection-1.56.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/9zm245ldv2xx6jg1vbfj4dzvx8m95igp-libdevil-1.7.8.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/qk7fxmbchjsnngk04b3a2qv5qa75vzi2-pango-1.40.14.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/2cy6lamprcnv0shvia6a07pa1l4xvrs4-graphviz-2.40.1.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/j5b146bc871z8s9mjgykwhlph6d0i77p-vala-0.38.8.drv': 13 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j5b146bc871z8s9mjgykwhlph6d0i77p-vala-0.38.8.drv' failed
```
