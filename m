From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix by using python-enabled boost
Date: Wed, 11 Jul 2018 02:40:27 +0000
Message-ID: <43312.c404026509@nixpkgs.nixlore.dev>
In-Reply-To: <43312@nixpkgs.nixlore.dev>
References: <43312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43312#issuecomment-404026509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43312&attempt_id=832dd27e-91f4-4a51-8a20-34114d9414bd)

Attempted: freecad

Partial log (click to expand)
```
[ 27%] Built target Complete
[ 27%] Built target CompleteGui
[ 28%] Built target Test
[ 28%] Built target QtUnitGui
[ 29%] Built target Image
[ 29%] Built target ImageGui
[ 32%] Built target Mesh
[ 34%] Built target MeshGui
building of '/nix/store/chn6si2mi1y89vsyh5cmhhddy24dnnpz-freecad-0.17.drv' timed out after 1800 seconds
error: build of '/nix/store/chn6si2mi1y89vsyh5cmhhddy24dnnpz-freecad-0.17.drv' failed
```
