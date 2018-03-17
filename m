From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: init at 0.9.9
Date: Sat, 17 Mar 2018 11:19:04 +0000
Message-ID: <36621.c373912614@nixpkgs.nixlore.dev>
In-Reply-To: <36621@nixpkgs.nixlore.dev>
References: <36621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36621#issuecomment-373912614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36621&attempt_id=61974724-3a83-42f0-94de-efc3dc2e7bdc)

Attempted: python2.pkgs.pymediainfo, python3.pkgs.pymediainfo, python2.pkgs.pyprind, python3.pkgs.pyprind, python2.pkgs.rawkit, python3.pkgs.rawkit, python2.pkgs.gphoto2, python3.pkgs.gphoto2

Partial log (click to expand)
```
/nix/store/37xd6gqvcah3qzm62s9yxgkvr21grw8i-python3.6-gphoto2-1.8.2/share/python-gphoto2/examples/set-camera-clock.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/143hazf8s5236kvprxlrgw9fdgzkrg0v-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/37xd6gqvcah3qzm62s9yxgkvr21grw8i-python3.6-gphoto2-1.8.2...
/nix/store/175in3mq84vcbpb27zsna571pnrvn14r-python2.7-pymediainfo-2.2.1
/nix/store/1hyazmgnmcq3p4nwf59xdrkf1grm88zq-python3.6-pymediainfo-2.2.1
/nix/store/m2zj7wx5kgiwq60vpqqj732s1sxycbsk-python2.7-PyPrind-2.11.2
/nix/store/llzww59l9dmr8w6plrf2kibz3cmv1330-python3.6-PyPrind-2.11.2
/nix/store/1rkkkl2az8qa1w51xcymsm0zmkfv5gks-python2.7-rawkit-0.6.0
/nix/store/bla9rdkhqvawb99s98ip62lpfprrmmya-python3.6-rawkit-0.6.0
/nix/store/rc39xr7zcjlgf00l7zx40xjy4mday08n-python2.7-gphoto2-1.8.2
/nix/store/37xd6gqvcah3qzm62s9yxgkvr21grw8i-python3.6-gphoto2-1.8.2
```
