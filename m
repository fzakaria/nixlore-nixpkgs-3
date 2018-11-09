From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.03 -> 2.14
Date: Fri, 09 Nov 2018 13:36:55 +0000
Message-ID: <50020.c437361456@nixpkgs.nixlore.dev>
In-Reply-To: <50020@nixpkgs.nixlore.dev>
References: <50020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50020#issuecomment-437361456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50020&attempt_id=94714deb-0380-4b5e-9c55-cfedd2c60fba)

Attempted: nasm

Partial log (click to expand)
```
cannot build derivation '/nix/store/q8s6r1pmv08vnnbfc6502z5cyk0pr8kw-libev-4.24.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i89brzqsfjip10s60irwm32hr4kdf3yv-perl-5.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x78krlrw49vyx94h56pz9xpv5b35f0vz-pkg-config-0.29.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yw9kqqc6ff7y51717wd1kk38gcc9f7xa-openssl-1.0.2p.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g2m72k1b1ydj2psdvh9fb1qjl0qzd4ym-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vw48bfni11di4b9z6c9w8sas3hjl5rd8-nghttp2-1.34.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/givzp014g5pdngsz3d5jpxdlrfnmdcd2-curl-7.62.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/6z69kqvqz27i67vyirkvbg6kb9lwrwy0-nasm-2.14.tar.bz2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mz2mvy24m1f94b7h38fdrrd2y2y74yna-nasm-2.14.drv': 3 dependencies couldn't be built
error: build of '/nix/store/mz2mvy24m1f94b7h38fdrrd2y2y74yna-nasm-2.14.drv' failed
```
