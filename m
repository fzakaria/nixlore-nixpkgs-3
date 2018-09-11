From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio-modules-bt: init at unstable-2018-09-11
Date: Tue, 11 Sep 2018 02:28:53 +0000
Message-ID: <46505.c420125451@nixpkgs.nixlore.dev>
In-Reply-To: <46505@nixpkgs.nixlore.dev>
References: <46505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46505#issuecomment-420125451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46505&attempt_id=a43440b3-599b-4a31-99c9-2d84161df625)

Attempted: pulseaudio-modules-bt

Partial log (click to expand)
```
shrinking /nix/store/a55fjd9q808jd6602bq6gf6a2ci2gnm1-pulseaudio-modules-bt-unstable-2018-09-11/lib/pulse-12.2/modules/module-bluetooth-policy.so
shrinking /nix/store/a55fjd9q808jd6602bq6gf6a2ci2gnm1-pulseaudio-modules-bt-unstable-2018-09-11/lib/pulse-12.2/modules/libbluez5-util.so
shrinking /nix/store/a55fjd9q808jd6602bq6gf6a2ci2gnm1-pulseaudio-modules-bt-unstable-2018-09-11/lib/pulse-12.2/modules/module-bluez5-discover.so
shrinking /nix/store/a55fjd9q808jd6602bq6gf6a2ci2gnm1-pulseaudio-modules-bt-unstable-2018-09-11/lib/pulse-12.2/modules/module-bluez5-device.so
shrinking /nix/store/a55fjd9q808jd6602bq6gf6a2ci2gnm1-pulseaudio-modules-bt-unstable-2018-09-11/lib/pulse-12.2/modules/libldacBT_enc.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a55fjd9q808jd6602bq6gf6a2ci2gnm1-pulseaudio-modules-bt-unstable-2018-09-11/lib
patching script interpreter paths in /nix/store/a55fjd9q808jd6602bq6gf6a2ci2gnm1-pulseaudio-modules-bt-unstable-2018-09-11
checking for references to /build in /nix/store/a55fjd9q808jd6602bq6gf6a2ci2gnm1-pulseaudio-modules-bt-unstable-2018-09-11...
/nix/store/a55fjd9q808jd6602bq6gf6a2ci2gnm1-pulseaudio-modules-bt-unstable-2018-09-11
```
