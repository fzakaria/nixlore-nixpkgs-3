From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.0 -> 1.14.1
Date: Fri, 11 May 2018 06:01:54 +0000
Message-ID: <40314.c388268570@nixpkgs.nixlore.dev>
In-Reply-To: <40314@nixpkgs.nixlore.dev>
References: <40314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40314#issuecomment-388268570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40314&attempt_id=02aa431d-6100-4a1f-859c-03b6c1327b53)

Attempted: wesnoth

Partial log (click to expand)
```
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/server.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/server_base.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/user_handler.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/simple_wml.cpp.o
[ 98%] Linking CXX static library libwesnoth-client.a
[ 98%] Built target wesnoth-client
Scanning dependencies of target wesnoth
[ 98%] Building CXX object src/CMakeFiles/wesnoth.dir/wesnoth.cpp.o
building of '/nix/store/agql4crz0b1p48x6p4k63r12z992hjy7-wesnoth-1.14.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/agql4crz0b1p48x6p4k63r12z992hjy7-wesnoth-1.14.1.drv' failed
```
