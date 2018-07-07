From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: shorten launch time marginally if an instance is already running
Date: Sat, 07 Jul 2018 13:03:09 +0000
Message-ID: <42839.c403214321@nixpkgs.nixlore.dev>
In-Reply-To: <42839@nixpkgs.nixlore.dev>
References: <42839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42839#issuecomment-403214321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42839&attempt_id=e8d43407-9a59-449a-99bb-12c17667c095)

Attempted: qutebrowser

Partial log (click to expand)
```
cannot build derivation '/nix/store/25hbaxxi3zzl5s1qw6j3r01l2qpdfkzr-qtmultimedia-5.11.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zn9mq9j0lwa5ipm76r65q7b7affwgpp4-qtquickcontrols-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fynsvgvjfvw5q7yvmm3c3x0m4kjimggg-qtsensors-5.11.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/n5zf7kha2lpyn082640fvlkjgkz88bq8-qtwebchannel-5.11.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1zp183wggf2mfz3xx8gvfxj5h850rz22-qtlocation-5.11.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gbhm5ra2xpsanma6x61ndaxfns691laq-qtwebengine-5.11.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5pm19llkjdhwgq3h97plngva99yfjfb6-qtwebkit-5.212-alpha-01-26-2018.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/jywy3dk7h8qm5m3rwx5rrmmynjf1byws-python3.6-PyQt-5.10.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/iz7shch3cg805j03ji7714k4kp9m7r23-qutebrowser-1.4.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/iz7shch3cg805j03ji7714k4kp9m7r23-qutebrowser-1.4.0.drv' failed
```
