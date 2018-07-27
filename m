From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update skarnet packages & add ssl support to s6-networking
Date: Fri, 27 Jul 2018 07:29:08 +0000
Message-ID: <44145.c408336388@nixpkgs.nixlore.dev>
In-Reply-To: <44145@nixpkgs.nixlore.dev>
References: <44145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44145#issuecomment-408336388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44145&attempt_id=f03ce5de-e722-48a3-b551-7dab4668a02d)

Attempted: execline, s6, s6-dns, s6-networking, s6-rc, skalibs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/c7dv3css2pafzkjkpa2b6n2vbkgsp7xp-s6-rc-0.4.0.1
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c7dv3css2pafzkjkpa2b6n2vbkgsp7xp-s6-rc-0.4.0.1
checking for references to /build in /nix/store/c7dv3css2pafzkjkpa2b6n2vbkgsp7xp-s6-rc-0.4.0.1...
/nix/store/971k6yd1wbyazrx9hbzksa7j6yyhsrz0-execline-2.5.0.0-bin
/nix/store/gv4lq419jyjmsbv0rv294y3wvsapcb0n-s6-2.7.1.1
/nix/store/g2z8sinfk7lps61b2c5sk61vsn9z6axd-s6-dns-2.3.0.0-bin
/nix/store/cc1i7bzair7a7q5vsidfmlh8fxx242j5-s6-networking-2.3.0.2-bin
/nix/store/48h9rczhy4px78rbxr1zwq9qy6h1zpqq-s6-rc-0.4.0.1-bin
/nix/store/v60xhcly622lphsfflkzy925y060x6py-skalibs-2.6.4.0-lib
```
