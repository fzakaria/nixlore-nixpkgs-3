From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.18 -> 1.18.1
Date: Sat, 10 Nov 2018 05:16:40 +0000
Message-ID: <50124.c437559344@nixpkgs.nixlore.dev>
In-Reply-To: <50124@nixpkgs.nixlore.dev>
References: <50124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50124#issuecomment-437559344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50124&attempt_id=b9988e2f-5ec2-4455-8938-184fe3908952)

Attempted: gdbm

Partial log (click to expand)
```
cannot build derivation '/nix/store/q8s6r1pmv08vnnbfc6502z5cyk0pr8kw-libev-4.24.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i89brzqsfjip10s60irwm32hr4kdf3yv-perl-5.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x78krlrw49vyx94h56pz9xpv5b35f0vz-pkg-config-0.29.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yw9kqqc6ff7y51717wd1kk38gcc9f7xa-openssl-1.0.2p.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g2m72k1b1ydj2psdvh9fb1qjl0qzd4ym-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vw48bfni11di4b9z6c9w8sas3hjl5rd8-nghttp2-1.34.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/givzp014g5pdngsz3d5jpxdlrfnmdcd2-curl-7.62.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/98msc2x6750swf52lsrnk8am24qsm6gi-gdbm-1.18.1.tar.gz.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mmnj26isz6qw3scdr930sjyx4c1m8r7x-gdbm-1.18.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/mmnj26isz6qw3scdr930sjyx4c1m8r7x-gdbm-1.18.1.drv' failed
```
