From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: Init at 0.9.1
Date: Sun, 10 Jun 2018 21:47:24 +0000
Message-ID: <41738.c396084492@nixpkgs.nixlore.dev>
In-Reply-To: <41738@nixpkgs.nixlore.dev>
References: <41738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41738#issuecomment-396084492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41738&attempt_id=e7af5809-a1c7-4cb6-afc5-d7f711ff0459)

Attempted: tiscamera

Partial log (click to expand)
```
shrinking /nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1/lib/libtcamprop.so.0.1
shrinking /nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1/lib/libtcam.so.0.9.1
shrinking /nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1/lib/libtcam-dfk73.so.0.9.1
shrinking /nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1/lib/tcam-0/libtcam-libusb.so.0.9.1
shrinking /nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1/lib/tcam-0/libtcam-v4l2.so.0.9.1
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1/lib  /nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1/bin
patching script interpreter paths in /nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1
checking for references to /build in /nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1...
/nix/store/61j05351y94vlczprn86rs8xvkcmnv5k-tiscamera-0.9.1
```
