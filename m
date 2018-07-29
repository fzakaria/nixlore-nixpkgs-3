From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scrcpy: init at 1.2
Date: Sun, 29 Jul 2018 21:58:50 +0000
Message-ID: <44101.c408708847@nixpkgs.nixlore.dev>
In-Reply-To: <44101@nixpkgs.nixlore.dev>
References: <44101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44101#issuecomment-408708847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44101&attempt_id=a873d084-52ab-4349-8c7b-0be722adc829)

Attempted: scrcpy

Partial log (click to expand)
```
Exception ignored in: <bound method Elf.__del__ of <mesonbuild.scripts.depfixer.Elf object at 0xffffbef30c50>>
Traceback (most recent call last):
  File "/nix/store/437d0y6wkkxyk43pr2zg9i6sml2rlxrj-meson-0.46.1/lib/python3.6/site-packages/mesonbuild/scripts/depfixer.py", line 132, in __del__
    if self.bf:
AttributeError: 'Elf' object has no attribute 'bf'
FAILED: meson-install
/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/bin/python3.6m /nix/store/437d0y6wkkxyk43pr2zg9i6sml2rlxrj-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/f9i2mb96syln3hqx1ds2hncrypmzgrf6-scrcpy-1.2.drv' failed with exit code 1
error: build of '/nix/store/f9i2mb96syln3hqx1ds2hncrypmzgrf6-scrcpy-1.2.drv' failed
```
