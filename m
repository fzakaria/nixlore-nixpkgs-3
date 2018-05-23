From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FeedReader 2.0
Date: Wed, 23 May 2018 01:38:44 +0000
Message-ID: <26090.c391192944@nixpkgs.nixlore.dev>
In-Reply-To: <26090@nixpkgs.nixlore.dev>
References: <26090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26090#issuecomment-391192944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26090&attempt_id=c9ea8923-aea3-4f74-8b62-9a2ab9fc050c)

Attempted: feedreader

Partial log (click to expand)
```
  CC       src/systemd/src/basic/libsystemd_nm_la-io-util.lo
  CC       src/systemd/src/basic/libsystemd_nm_la-mempool.lo
building of '/nix/store/ix61k6cjbyiink6h8g5lj7gdzrh3cmg5-network-manager-1.10.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/9bhjkrblgnx98wjrpfv6px9cfdsgpzpv-libproxy-0.4.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/akjabf7nyv33bvpv8r3d9lrxcgp4d96z-glib-networking-2.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hl5906g3vvmpzmwplc1yli6pj4mds08b-geoclue-2.4.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l5izkdan7pals84rkl1d2g5yjps0fwjx-webkitgtk-2.20.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7aib3lv4zrxkvxcdm502nl7lxr28dc0w-gnome-online-accounts-3.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lrp0s0jyhlvk2l8pgwhn9i14qgdzc5f0-FeedReader-2.2.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lrp0s0jyhlvk2l8pgwhn9i14qgdzc5f0-FeedReader-2.2.drv' failed
```
