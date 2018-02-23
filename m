From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Fri, 23 Feb 2018 19:25:12 +0000
Message-ID: <34971.c368113553@nixpkgs.nixlore.dev>
In-Reply-To: <34971@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#issuecomment-368113553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34971&attempt_id=4c2c7a7f-b031-4f55-bcc2-b3faf558089e)

Partial log (click to expand)
```
scons: *** [thirdparty/thekla_atlas/nvmesh/param/SingleFaceMap.x11.tools.64.o] Error 1
scons: *** [thirdparty/thekla_atlas/nvmesh/param/AtlasPacker.x11.tools.64.o] Error 1
scons: *** [thirdparty/thekla_atlas/nvmesh/weld/VertexWeld.x11.tools.64.o] Error 1
scons: *** [thirdparty/thekla_atlas/nvmesh/param/Util.x11.tools.64.o] Error 1
scons: *** [thirdparty/thekla_atlas/nvmesh/weld/Snap.x11.tools.64.o] Error 1
scons: *** [thirdparty/thekla_atlas/nvmesh/param/AtlasBuilder.x11.tools.64.o] Error 1
scons: *** [thirdparty/thekla_atlas/thekla/thekla_atlas.x11.tools.64.o] Error 1
scons: building terminated because of errors.
builder for '/nix/store/gy7y6bmdhsz6nmfvsjsa6g4kgg7bsbbr-godot-3.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/gy7y6bmdhsz6nmfvsjsa6g4kgg7bsbbr-godot-3.0.drv' failed
```
