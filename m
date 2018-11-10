From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: 9.100.5 -> 9.200.4
Date: Sat, 10 Nov 2018 23:46:21 +0000
Message-ID: <50199.c437630923@nixpkgs.nixlore.dev>
In-Reply-To: <50199@nixpkgs.nixlore.dev>
References: <50199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50199#issuecomment-437630923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50199&attempt_id=977f86bd-14a1-4191-9e55-f134bbd5400d)

Attempted: gnss-sdr, openmolcas

Partial log (click to expand)
```
cannot build derivation '/nix/store/q3pv07v48jyh8qzgpm1r8wjv6yc5va57-tls-1.4.1.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/x94qhdgjjn6pi5zhcnbxp6csmndvyvrh-connection-0.2.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/793ymrxpa1nmc0h9qbyb705hzaqpc6aa-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/qcpay92v35qx4jgpckq7krz513ah3sdv-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/a1snaj0bpwzl00skil0a6xz97i0mkilf-pandoc-2.2.1.drv': 40 dependencies couldn't be built
cannot build derivation '/nix/store/2r6n4ij8p62869sx23fkhd6w9jy9nmap-rdma-core-20.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lbbwcz4vcny5s1byc5r3q09078ww6db6-openmpi-3.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nwffaipvaa2na21pb2mx7hphfwsv66cw-globalarrays-5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pm3zz9aqgsv2325h56qzhicl6p8qbssl-openmolcas-18.09.drv': 2 dependencies couldn't be built
error: build of '/nix/store/27y28fvzb7zxr7qgzr6bjp9l643jjply-gnss-sdr-0.0.9.drv', '/nix/store/pm3zz9aqgsv2325h56qzhicl6p8qbssl-openmolcas-18.09.drv' failed
```
