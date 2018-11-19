From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Mon, 19 Nov 2018 03:31:04 +0000
Message-ID: <50634.c439761448@nixpkgs.nixlore.dev>
In-Reply-To: <50634@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#issuecomment-439761448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50634&attempt_id=6522b309-484b-45df-8ca5-c221e5855e9c)

Attempted: pythonPackages.magic-wormhole, python3Packages.magic-wormhole

Partial log (click to expand)
```
cannot build derivation '/nix/store/0f4i50l22l3ljq8yp777xpnaa3vnzyi2-python2.7-magic-wormhole-mailbox-server-0.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j52zw1nywrbmgs29mfnq9zlazfvff76r-python2.7-magic-wormhole-0.11.2.drv': 2 dependencies couldn't be built
Processing ./autobahn-18.8.2-py2.py3-none-any.whl
Collecting txaio>=18.8.1 (from autobahn==18.8.2)
  Could not find a version that satisfies the requirement txaio>=18.8.1 (from autobahn==18.8.2) (from versions: )
No matching distribution found for txaio>=18.8.1 (from autobahn==18.8.2)
builder for '/nix/store/2bg03iamlbx34p92qrbbw732vr2bw1vd-python3.6-autobahn-18.8.2.drv' failed with exit code 1
cannot build derivation '/nix/store/4pifabnvb5zkmglh7ks9rrjichiiafhk-python3.6-magic-wormhole-mailbox-server-0.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j46v2xls68bw1a0vnk0l8vvgc1s4z79s-python3.6-magic-wormhole-0.11.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/j46v2xls68bw1a0vnk0l8vvgc1s4z79s-python3.6-magic-wormhole-0.11.2.drv', '/nix/store/j52zw1nywrbmgs29mfnq9zlazfvff76r-python2.7-magic-wormhole-0.11.2.drv' failed
```
