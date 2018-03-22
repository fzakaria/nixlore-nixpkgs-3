From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various cleanups of meson projects
Date: Thu, 22 Mar 2018 10:38:17 +0000
Message-ID: <37613.c375257903@nixpkgs.nixlore.dev>
In-Reply-To: <37613@nixpkgs.nixlore.dev>
References: <37613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37613#issuecomment-375257903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37613&attempt_id=9e5d4d55-3826-48b3-b3a7-66d9c40859aa)

Attempted: colord, dbus-broker, deja-dup, pipewire

Partial log (click to expand)
```
cannot build derivation '/nix/store/i25xawb6apdrcgwxhps5caa7vadlhgal-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pr02r163bw4vq01zpw22fazwgr0yi40k-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3g0m5a1rbg0fm64qfbgql481yng6sb2r-webkitgtk-2.20.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4b8lwi5vxa0sbf7wz946yd1jp3k20lfz-gnome-online-accounts-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6hkl7q0zhfbw9siql4pdxvbbp59ghjxb-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m6w0xsqcs3g4v0rkjns277l3qpxph7k9-evolution-data-server-3.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3zw0pn8qg36cds8lcgslh3z5m96scinj-tracker-miners-2.0.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/s2rqgiwmv0q2ymv94hsmfccnwwd1f2yx-nautilus-3.28.0.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6mwvywhff8y1cy7qcby5cdfyl1g8nvm8-deja-dup-36.3.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6mwvywhff8y1cy7qcby5cdfyl1g8nvm8-deja-dup-36.3.drv' failed
```
