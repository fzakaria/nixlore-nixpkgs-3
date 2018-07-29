From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scrcpy: init at 1.2
Date: Sun, 29 Jul 2018 21:58:59 +0000
Message-ID: <44101.c408708857@nixpkgs.nixlore.dev>
In-Reply-To: <44101@nixpkgs.nixlore.dev>
References: <44101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44101#issuecomment-408708857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44101&attempt_id=e2302547-071b-4a38-9766-2d4865b958f1)

Attempted: scrcpy

Partial log (click to expand)
```
Exception ignored in: <bound method Elf.__del__ of <mesonbuild.scripts.depfixer.Elf object at 0x7ffff7eb3c50>>
Traceback (most recent call last):
  File "/nix/store/cpawq57lnrifd8zgx5mllg3i8adsaypv-meson-0.46.1/lib/python3.6/site-packages/mesonbuild/scripts/depfixer.py", line 132, in __del__
    if self.bf:
AttributeError: 'Elf' object has no attribute 'bf'
FAILED: meson-install
/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3.6m /nix/store/cpawq57lnrifd8zgx5mllg3i8adsaypv-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/gqhih94yvh4grsml985xyrz9wv485as8-scrcpy-1.2.drv' failed with exit code 1
error: build of '/nix/store/gqhih94yvh4grsml985xyrz9wv485as8-scrcpy-1.2.drv' failed
```
