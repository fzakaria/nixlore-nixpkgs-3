From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-glib: 0.108 -> 0.110
Date: Sat, 12 May 2018 15:00:39 +0000
Message-ID: <38736.c388560946@nixpkgs.nixlore.dev>
In-Reply-To: <38736@nixpkgs.nixlore.dev>
References: <38736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38736#issuecomment-388560946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38736&attempt_id=46156c03-7e97-4f0a-a56f-b71453872a14)

Attempted: dbus-glib

Partial log (click to expand)
```
cannot build derivation '/nix/store/5fy1iwz9kbi3s0qybzvf7wbljhf5jn3v-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/bz94f2vdl32w045s1fp590ilv5753z21-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/2grm6mmjlj5x547jq0xlp2lw124rkg2a-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nkx7qv9j1aarzm3pajx1njyj1fp5j568-xcb-proto-1.12.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cdw2bafrvfv17vhcvnxh5jjrgwh35x0x-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/g26fqxvkdsh9ay105xbdffh7bznqxf0l-libxcb-1.12.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/j1x2ffgamsn0frypqgwiq70rvyb09ykj-libX11-1.6.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/3r8ydv76yc9dqgmdxg9z1m8yk3dr7agv-dbus-1.12.8.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/p9zrmdqa53s4ki6v3dhf25hwcdng82p7-dbus-glib-0.110.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/p9zrmdqa53s4ki6v3dhf25hwcdng82p7-dbus-glib-0.110.drv' failed
```
