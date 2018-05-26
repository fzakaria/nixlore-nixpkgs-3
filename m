From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-texture-tools: 2.1.0 -> 2.1.1
Date: Sat, 26 May 2018 19:16:38 +0000
Message-ID: <41109.c392282582@nixpkgs.nixlore.dev>
In-Reply-To: <41109@nixpkgs.nixlore.dev>
References: <41109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41109#issuecomment-392282582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41109&attempt_id=47354b51-c45a-4b71-ba43-04a774e3fe3d)

Attempted: nvidia-texture-tools

Partial log (click to expand)
```
[ 36%] Building CXX object src/bc7/CMakeFiles/bc7.dir/avpcl_mode4.cpp.o
[ 37%] Building CXX object src/bc7/CMakeFiles/bc7.dir/avpcl_mode5.cpp.o
[ 37%] Building CXX object src/bc7/CMakeFiles/bc7.dir/avpcl_mode6.cpp.o
[ 38%] Building CXX object src/bc7/CMakeFiles/bc7.dir/avpcl_mode7.cpp.o
[ 39%] Building CXX object src/bc7/CMakeFiles/bc7.dir/avpcl_utils.cpp.o
[ 40%] Linking CXX static library libbc7.a
[ 40%] Built target bc7
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/qc0m4c5scvblh751zhidi7n59ya1q7i7-nvidia-texture-tools-2.1.1.drv' failed with exit code 2
error: build of '/nix/store/qc0m4c5scvblh751zhidi7n59ya1q7i7-nvidia-texture-tools-2.1.1.drv' failed
```
