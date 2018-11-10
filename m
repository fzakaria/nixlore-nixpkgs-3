From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.79 -> 2.80
Date: Sat, 10 Nov 2018 11:35:32 +0000
Message-ID: <50160.c437577677@nixpkgs.nixlore.dev>
In-Reply-To: <50160@nixpkgs.nixlore.dev>
References: <50160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50160#issuecomment-437577677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50160&attempt_id=4afb83eb-8a0a-4a00-aa1b-4e1836d8c6f7)

Attempted: dnsmasq

Partial log (click to expand)
```
cannot build derivation '/nix/store/yw9kqqc6ff7y51717wd1kk38gcc9f7xa-openssl-1.0.2p.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g2m72k1b1ydj2psdvh9fb1qjl0qzd4ym-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vw48bfni11di4b9z6c9w8sas3hjl5rd8-nghttp2-1.34.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/givzp014g5pdngsz3d5jpxdlrfnmdcd2-curl-7.62.0.drv': 6 dependencies couldn't be built
output '/nix/store/f0ilrya5bvi8g8xhsk85317vy226y643-stdenv-darwin' is not allowed to refer to the following paths:
     /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools
cannot build derivation '/nix/store/rr7blj1byprpbqs9p2yn8vblay301j10-mirrors-list.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5wk04gv20d26p2xrhcn4fh0hr6xi8dvb-dnsmasq-2.80.tar.xz.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9jzrnwczfbj6qxkqb2p3js2q3aq0mknb-dnsmasq-2.80.drv': 5 dependencies couldn't be built
error: build of '/nix/store/9jzrnwczfbj6qxkqb2p3js2q3aq0mknb-dnsmasq-2.80.drv' failed
```
