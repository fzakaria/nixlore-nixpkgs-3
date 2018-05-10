From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysensors: init at 2017-07-13
Date: Thu, 10 May 2018 17:41:32 +0000
Message-ID: <38957.c388128485@nixpkgs.nixlore.dev>
In-Reply-To: <38957@nixpkgs.nixlore.dev>
References: <38957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38957#issuecomment-388128485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38957&attempt_id=93b7b977-9cf0-426d-8122-71e4d83a9bdf)

Attempted: python2.pkgs.pysensors, python3.pkgs.pysensors

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lw9ffsjjh1r4xdkhjbra8hb0gbsvwjsz-python3.6-pysensors-2017-07-13
shrinking /nix/store/lw9ffsjjh1r4xdkhjbra8hb0gbsvwjsz-python3.6-pysensors-2017-07-13/lib/python3.6/site-packages/sensors.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lw9ffsjjh1r4xdkhjbra8hb0gbsvwjsz-python3.6-pysensors-2017-07-13/lib
patching script interpreter paths in /nix/store/lw9ffsjjh1r4xdkhjbra8hb0gbsvwjsz-python3.6-pysensors-2017-07-13
checking for references to /build in /nix/store/lw9ffsjjh1r4xdkhjbra8hb0gbsvwjsz-python3.6-pysensors-2017-07-13...
/nix/store/k2wvfd7b84jyh7wfa6420ajy2dxjf2km-python2.7-pysensors-2017-07-13
/nix/store/lw9ffsjjh1r4xdkhjbra8hb0gbsvwjsz-python3.6-pysensors-2017-07-13
```
