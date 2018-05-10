From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysensors: init at 2017-07-13
Date: Thu, 10 May 2018 17:41:25 +0000
Message-ID: <38957.c388128456@nixpkgs.nixlore.dev>
In-Reply-To: <38957@nixpkgs.nixlore.dev>
References: <38957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38957#issuecomment-388128456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38957&attempt_id=609b9b6a-5b03-4347-965d-9b0480be0a65)

Attempted: python2.pkgs.pysensors, python3.pkgs.pysensors

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/scvnjs2266ykq2iq1r7wc70zs0lidpxh-python3.6-pysensors-2017-07-13
shrinking /nix/store/scvnjs2266ykq2iq1r7wc70zs0lidpxh-python3.6-pysensors-2017-07-13/lib/python3.6/site-packages/sensors.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/scvnjs2266ykq2iq1r7wc70zs0lidpxh-python3.6-pysensors-2017-07-13/lib
patching script interpreter paths in /nix/store/scvnjs2266ykq2iq1r7wc70zs0lidpxh-python3.6-pysensors-2017-07-13
checking for references to /build in /nix/store/scvnjs2266ykq2iq1r7wc70zs0lidpxh-python3.6-pysensors-2017-07-13...
/nix/store/lmawfvhpwb77hbhrlga7m9nrsvdlja5y-python2.7-pysensors-2017-07-13
/nix/store/scvnjs2266ykq2iq1r7wc70zs0lidpxh-python3.6-pysensors-2017-07-13
```
