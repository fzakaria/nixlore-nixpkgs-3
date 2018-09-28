From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: 3.7.13.3 -> 3.7.13.4
Date: Fri, 28 Sep 2018 22:00:34 +0000
Message-ID: <47491.c425577986@nixpkgs.nixlore.dev>
In-Reply-To: <47491@nixpkgs.nixlore.dev>
References: <47491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47491#issuecomment-425577986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47491&attempt_id=54c3f178-b92e-482d-9e08-d06c45f39104)

Attempted: gnuradio

Partial log (click to expand)
```
shrinking /nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4/share/gnuradio/examples/uhd/.tags_demo-wrapped
shrinking /nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4/share/gnuradio/examples/qt-gui/.display_qt-wrapped
shrinking /nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4/share/gnuradio/examples/audio/.dial_tone-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4/lib  /nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4/bin
patching script interpreter paths in /nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4
/nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4/bin/.gr-perf-monitorx-wrapped: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
/nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4/bin/.gr-ctrlport-monitor-wrapped: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
checking for references to /build in /nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4...
/nix/store/1mskx95zpa8kp4f1fz1zv7nif8hcb15f-gnuradio-3.7.13.4
```
