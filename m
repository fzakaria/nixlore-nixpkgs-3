From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix on Darwin
Date: Sun, 25 Mar 2018 20:35:37 +0000
Message-ID: <31637.c376001319@nixpkgs.nixlore.dev>
In-Reply-To: <31637@nixpkgs.nixlore.dev>
References: <31637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31637#issuecomment-376001319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31637&attempt_id=153170ba-7f79-4f81-a4bf-3a34243f41f7)

Attempted: blender

Partial log (click to expand)
```
[ 50%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/object_deform.c.o
[ 50%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/object_dupli.c.o
[ 50%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/object_update.c.o
[ 50%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/ocean.c.o
[ 50%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/outliner_treehash.c.o
[ 50%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/packedFile.c.o
[ 50%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/paint.c.o
[ 50%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/particle.c.o
building of '/nix/store/9al2p1bk2mql1ncjnl781idv3yx2lsy8-blender-2.79a.drv' timed out after 3600 seconds
error: build of '/nix/store/9al2p1bk2mql1ncjnl781idv3yx2lsy8-blender-2.79a.drv' failed
```
