From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-sharp-2_0: fix build
Date: Tue, 04 Sep 2018 20:57:03 +0000
Message-ID: <46060.c418515180@nixpkgs.nixlore.dev>
In-Reply-To: <46060@nixpkgs.nixlore.dev>
References: <46060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46060#issuecomment-418515180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46060&attempt_id=d03c4543-0750-46a4-952b-51537c02c347)

Attempted: dbus-sharp-2_0, tomboy

Partial log (click to expand)
```
copying path '/nix/store/waxc5m8nygzfh02cna452qxiiwqqwqd4-gnome-vfs-2.24.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/z0wsshnm2wl8y5sga8a1cn94qpd1zc43-libgnome-2.32.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s5kg9rl96sqviiwmv0zqrgcmp6dn8ymx-libbonoboui-2.24.5' from 'https://cache.nixos.org'...
copying path '/nix/store/5839d1bskq78n6852ybgma1wgdhswfp5-libgnome-2.32.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yvm7sy180q4h1b8hyj22apcvc24pf7dn-libgnomeui-2.24.5' from 'https://cache.nixos.org'...
copying path '/nix/store/bkd8bvafk1lmqvjkfinckh25qd9v6y1c-libbonoboui-2.24.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/63ldj7akrk69gp8zk6c1cf2vmhm76afx-libgnomeui-2.24.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ry14s8ap3kwdh8gcym4zlg2sij44r92d-gnome-sharp-2.24.1' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/xiyrix7fj1f5rkg16463yrhxzyclx14q-tomboy-1.15.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xiyrix7fj1f5rkg16463yrhxzyclx14q-tomboy-1.15.9.drv' failed
```
