From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Tue, 20 Feb 2018 20:36:09 +0000
Message-ID: <34477.c367110619@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-367110619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=53cf6a84-ad92-4e01-ade3-255bddde4e46)

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/2zk7yd0w96mmjfm7hs4zjhwh6ng68bh6-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/2zk7yd0w96mmjfm7hs4zjhwh6ng68bh6-ncurses-6.1-dev/bin/tabs to /nix/store/yfnys8891ip2zcs5pbf0sm5f6a814w23-ncurses-6.1/bin/tabs
rmdir: failed to remove '/nix/store/2zk7yd0w96mmjfm7hs4zjhwh6ng68bh6-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/2zk7yd0w96mmjfm7hs4zjhwh6ng68bh6-ncurses-6.1-dev/bin/tic to /nix/store/yfnys8891ip2zcs5pbf0sm5f6a814w23-ncurses-6.1/bin/tic
rmdir: failed to remove '/nix/store/2zk7yd0w96mmjfm7hs4zjhwh6ng68bh6-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/2zk7yd0w96mmjfm7hs4zjhwh6ng68bh6-ncurses-6.1-dev/bin/tput to /nix/store/yfnys8891ip2zcs5pbf0sm5f6a814w23-ncurses-6.1/bin/tput
rmdir: failed to remove '/nix/store/2zk7yd0w96mmjfm7hs4zjhwh6ng68bh6-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/2zk7yd0w96mmjfm7hs4zjhwh6ng68bh6-ncurses-6.1-dev/bin/tset to /nix/store/yfnys8891ip2zcs5pbf0sm5f6a814w23-ncurses-6.1/bin/tset
rmdir: failed to remove '/nix/store/2zk7yd0w96mmjfm7hs4zjhwh6ng68bh6-ncurses-6.1-dev/bin': Directory not empty
/nix/store/yfnys8891ip2zcs5pbf0sm5f6a814w23-ncurses-6.1
```
