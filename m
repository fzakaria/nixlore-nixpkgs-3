From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Sat, 03 Mar 2018 06:49:49 +0000
Message-ID: <35513.c370124782@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-370124782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35513&attempt_id=2026d43d-bc8f-4e64-afc0-d4b08eb732b2)

Partial log (click to expand)
```
cannot build derivation '/nix/store/9lr40sr5ly7xlccshsy9nmrbfxc66d01-epiphany-3.26.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ik2kfifcvb8g51djmvk9in6r4xcc3r59-gnome-online-accounts-3.26.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dvybrkxvad9ppjbjximfl6s6lqg7xh3x-gnome-control-center-3.26.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/lwh9snm742qqbrph17b8wazmhw9hk61g-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1ihwy028cscyqvllc57c3xqbvzznz42q-evolution-data-server-3.26.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/l29iq725pr32m8sn4pjsin7yxa0gdfrb-gnome-shell-3.26.2.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/y95cgjilj9wnhfkabry9plai6gh3c297-tracker-miners-2.0.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rja0c8mvgi2s8vdid1iaryy2d2sza433-nautilus-3.26.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rp0lq62qf57xqgv0qhk0zzsigxajg8n3-deja-dup-36.3.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9lr40sr5ly7xlccshsy9nmrbfxc66d01-epiphany-3.26.4.drv', '/nix/store/l29iq725pr32m8sn4pjsin7yxa0gdfrb-gnome-shell-3.26.2.drv', '/nix/store/rp0lq62qf57xqgv0qhk0zzsigxajg8n3-deja-dup-36.3.drv' failed
```
