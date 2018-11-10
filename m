From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5-threadsafe: 1.10.3 -> 1.10.4
Date: Sat, 10 Nov 2018 01:25:57 +0000
Message-ID: <50100.c437545015@nixpkgs.nixlore.dev>
In-Reply-To: <50100@nixpkgs.nixlore.dev>
References: <50100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50100#issuecomment-437545015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50100&attempt_id=6e54095e-394b-4a42-bd25-225f7fbe1f33)

Attempted: hdf5-threadsafe

Partial log (click to expand)
```
cannot build derivation '/nix/store/g2m72k1b1ydj2psdvh9fb1qjl0qzd4ym-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vw48bfni11di4b9z6c9w8sas3hjl5rd8-nghttp2-1.34.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/givzp014g5pdngsz3d5jpxdlrfnmdcd2-curl-7.62.0.drv': 6 dependencies couldn't be built
output '/nix/store/f0ilrya5bvi8g8xhsk85317vy226y643-stdenv-darwin' is not allowed to refer to the following paths:
     /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools
cannot build derivation '/nix/store/rr7blj1byprpbqs9p2yn8vblay301j10-mirrors-list.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pcwf282y47nbd11hc2j5abwsn88i9lsm-remove-references-to.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wipb34wh2z8gkgwgmclwr8s21r6q5chl-hdf5-1.10.4.tar.bz2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/j72d1r276mcfadgvcmg3aapksycxplp7-hdf5-1.10.4.drv': 3 dependencies couldn't be built
error: build of '/nix/store/j72d1r276mcfadgvcmg3aapksycxplp7-hdf5-1.10.4.drv' failed
```
