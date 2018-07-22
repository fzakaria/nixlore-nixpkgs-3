From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skarnet software: Rename attributes & split outputs
Date: Sun, 22 Jul 2018 19:56:37 +0000
Message-ID: <43980.c406892297@nixpkgs.nixlore.dev>
In-Reply-To: <43980@nixpkgs.nixlore.dev>
References: <43980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43980#issuecomment-406892297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43980&attempt_id=3bd05687-89e9-4b62-b3dd-806b08b99ef0)

Attempted: skalibs, s6-linux-utils, execline, s6-portable-utils, s6-dns, s6-networking, s6-rc, s6

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/03v73sfks3ri9l9rh999pimgdrvc8v7m-s6-rc-0.3.0.0
checking for references to /build in /nix/store/03v73sfks3ri9l9rh999pimgdrvc8v7m-s6-rc-0.3.0.0...
/nix/store/lvx3v3yn35y64mrvixv62pxc1w3mj1yx-skalibs-2.6.0.1-lib
/nix/store/vjlprnlr00d2x6vd4izx63r1hiwncn84-s6-linux-utils-2.4.0.2-bin
/nix/store/fg68nx39cs1d8r944db5za14rmik0fzg-execline-2.3.0.3-bin
/nix/store/5lqg3z23x9rvdfkb0cnv638iwhfc2dxj-s6-portable-utils-2.2.1.1-bin
/nix/store/knr8hynzap662f08aas8a8ivp2f0y91z-s6-dns-2.2.0.1-bin
/nix/store/k3aa7zlk79kx8zgic8xxszq9y0kk2cv9-s6-networking-2.3.0.2-bin
/nix/store/arh6xx7w3kssw3vip7lx6lv8kwyv2rhr-s6-rc-0.3.0.0-bin
/nix/store/vfbipvnx1j6rfhdnwn8zqk14m1wxaw0c-s6-2.6.1.1
```
