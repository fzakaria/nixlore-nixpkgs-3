From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.2 -> 1.14.3
Date: Tue, 19 Jun 2018 02:41:06 +0000
Message-ID: <42195.c398256428@nixpkgs.nixlore.dev>
In-Reply-To: <42195@nixpkgs.nixlore.dev>
References: <42195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42195#issuecomment-398256428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42195&attempt_id=6e98cebe-d8f3-46db-b7df-4482771e5bfa)

Attempted: wesnoth

Partial log (click to expand)
```
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/ban.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/user_handler.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/player.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/game.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/player_network.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/sample_user_handler.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/server_base.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnothd.dir/server/simple_wml.cpp.o
building of '/nix/store/pyvjksrlf2pamglj7ayqh7fb8wn6s1gj-wesnoth-1.14.3.drv' timed out after 3600 seconds
error: build of '/nix/store/pyvjksrlf2pamglj7ayqh7fb8wn6s1gj-wesnoth-1.14.3.drv' failed
```
