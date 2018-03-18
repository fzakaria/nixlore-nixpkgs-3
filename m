From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skrooge: do not build designer library, switch to qtwebengine
Date: Sun, 18 Mar 2018 14:20:44 +0000
Message-ID: <35571.c374002975@nixpkgs.nixlore.dev>
In-Reply-To: <35571@nixpkgs.nixlore.dev>
References: <35571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35571#issuecomment-374002975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35571&attempt_id=3f9ca4a8-6825-41b0-8c28-d04837c727ac)

Attempted: skrooge

Partial log (click to expand)
```
[7822/17597] CXX obj/ui/gfx/mojo/mojo/accelerated_widget.mojom.o
[7823/17597] CXX obj/ui/gfx/mojo/mojo/icc_profile.mojom.o
[7824/17597] CXX obj/ui/gfx/mojo/mojo/overlay_transform.mojom.o
[7825/17597] STAMP obj/ui/gfx/mojo/mojo_shared_cpp_sources.inputdeps.stamp
[7826/17597] CXX obj/ui/gfx/mojo/mojo/color_space.mojom.o
[7827/17597] CXX obj/ui/gfx/mojo/mojo/selection_bound.mojom.o
[7828/17597] CXX obj/ui/gfx/mojo/mojo/buffer_types.mojom.o
building of '/nix/store/ypwg1mvprjapa6p986jzw31nnw294nms-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/w2zcjfpzkk6hg08f1l0jxn8k8gnh140d-skrooge-2.11.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w2zcjfpzkk6hg08f1l0jxn8k8gnh140d-skrooge-2.11.0.drv' failed
```
