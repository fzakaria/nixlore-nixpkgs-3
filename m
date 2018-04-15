From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysensors: init at 2017-07-13
Date: Sun, 15 Apr 2018 12:28:08 +0000
Message-ID: <38957.c381402740@nixpkgs.nixlore.dev>
In-Reply-To: <38957@nixpkgs.nixlore.dev>
References: <38957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38957#issuecomment-381402740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38957&attempt_id=f6add262-680d-406c-bc29-c53cfe27de25)

Attempted: python2.pkgs.pysensors, python3.pkgs.pysensors

Partial log (click to expand)
```
writing manifest file 'sensors.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-3.6/sensors.cpython-36m-aarch64-linux-gnu.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/8vqc12pa0qwhizp15nqjs177c0wdvqq2-python2.7-pysensors-2018-04-15
/nix/store/kyfjiylbc9d5g0xxnz7bni5qamcqckd9-python3.6-pysensors-2018-04-15
```
