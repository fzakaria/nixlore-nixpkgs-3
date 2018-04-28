From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] quassel: 0.12.4 fix RCE & DOS
Date: Sat, 28 Apr 2018 13:11:24 +0000
Message-ID: <39644.c385174971@nixpkgs.nixlore.dev>
In-Reply-To: <39644@nixpkgs.nixlore.dev>
References: <39644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39644#issuecomment-385174971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39644&attempt_id=1c5ea38e-92aa-4d7e-a119-b22faae72621)

Attempted: quassel

Partial log (click to expand)
```
cannot build derivation '/nix/store/s3k1y9bzy0fda0f0wzmjvrlw4bl2bd43-kglobalaccel-5.37.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/l525wmi1yvqb0lsis933bl7c2ipnr6kp-kiconthemes-5.37.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/jqdba59hf24c6bra29y1hrkjx6i1czxf-ktextwidgets-5.37.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/g2crngsd2y1gmhwvxg5jav4fn1mhi3n2-kwallet-5.37.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/m6p5s1liz4miaps8bw64907xs1p91wlz-kxmlgui-5.37.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/a0f1z6arf0d9k4fyijg53ih34bnq0mf1-kbookmarks-5.37.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/v71nw02b8r6y3z4918dlj91s4glw1w9j-kio-5.37.0.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/dp0fjjaqk28z7ff9sn1gzlpxp4d3a4y9-knotifyconfig-5.37.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2qbii4zwfv5lwvy3f379xl1dn9na1pv2-quassel-kf5-0.12.4.drv': 13 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2qbii4zwfv5lwvy3f379xl1dn9na1pv2-quassel-kf5-0.12.4.drv' failed
```
