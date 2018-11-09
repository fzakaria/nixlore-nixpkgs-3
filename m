From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: 1.6.65 -> 1.6.66
Date: Fri, 09 Nov 2018 16:45:55 +0000
Message-ID: <50027.c437419880@nixpkgs.nixlore.dev>
In-Reply-To: <50027@nixpkgs.nixlore.dev>
References: <50027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50027#issuecomment-437419880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50027&attempt_id=0ce27f4c-6f42-4f95-bddb-5b07152af677)

Attempted: blender

Partial log (click to expand)
```
/build/blender-2.79b/source/blender/blenkernel/intern/font.c:1051:13: warning: 'yoff' may be used uninitialized in this function [-Wmaybe-uninitialized]
     ct->yof += yoff;
             ^~
/build/blender-2.79b/source/blender/blenkernel/intern/font.c:1030:14: warning: 'yoff' may be used uninitialized in this function [-Wmaybe-uninitialized]
      ct->yof += yoff;
              ^~
[ 49%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/freestyle.c.o
[ 49%] Building C object source/blender/blenkernel/CMakeFiles/bf_blenkernel.dir/intern/gpencil.c.o
building of '/nix/store/dfzrp6hr353adbwgrkxkxx6w4p1xsrcl-blender-2.79b.drv' timed out after 3600 seconds
error: build of '/nix/store/dfzrp6hr353adbwgrkxkxx6w4p1xsrcl-blender-2.79b.drv' failed
```
