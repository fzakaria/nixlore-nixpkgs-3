From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: update hash missed in update to 0.43.0
Date: Mon, 30 Apr 2018 19:45:51 +0000
Message-ID: <39738.c385507748@nixpkgs.nixlore.dev>
In-Reply-To: <39738@nixpkgs.nixlore.dev>
References: <39738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39738#issuecomment-385507748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39738&attempt_id=4be4a452-cc47-4139-bbf9-7cae3dd2cf4b)

Attempted: openmw

Partial log (click to expand)
```
[ 79%] Building CXX object apps/opencs/CMakeFiles/openmw-cs.dir/view/render/instanceselectionmode.cpp.o
[ 79%] Building CXX object apps/opencs/CMakeFiles/openmw-cs.dir/view/render/instancemovemode.cpp.o
[ 79%] Building CXX object apps/opencs/CMakeFiles/openmw-cs.dir/view/render/orbitcameramode.cpp.o
[ 79%] Building CXX object apps/opencs/CMakeFiles/openmw-cs.dir/view/render/pathgridmode.cpp.o
[ 79%] Building CXX object apps/opencs/CMakeFiles/openmw-cs.dir/view/render/selectionmode.cpp.o
[ 79%] Building CXX object apps/opencs/CMakeFiles/openmw-cs.dir/view/render/pathgridselectionmode.cpp.o
[ 80%] Building CXX object apps/opencs/CMakeFiles/openmw-cs.dir/view/render/cameracontroller.cpp.o
[ 80%] Building CXX object apps/opencs/CMakeFiles/openmw-cs.dir/view/render/cellwater.cpp.o
building of '/nix/store/wpbxa9amxl8kd7qz4g7yv9ym58ygjdv7-openmw-0.43.0.drv' timed out after 3600 seconds
error: build of '/nix/store/wpbxa9amxl8kd7qz4g7yv9ym58ygjdv7-openmw-0.43.0.drv' failed
```
