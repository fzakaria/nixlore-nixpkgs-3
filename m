From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5-threadsafe: 1.10.3 -> 1.10.4
Date: Sat, 10 Nov 2018 01:30:16 +0000
Message-ID: <50100.c437545632@nixpkgs.nixlore.dev>
In-Reply-To: <50100@nixpkgs.nixlore.dev>
References: <50100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50100#issuecomment-437545632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50100&attempt_id=3483e3ff-b994-4d4f-8d80-41ce512b0dea)

Attempted: hdf5-threadsafe

Partial log (click to expand)
```
shrinking /nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4/bin/h5diff
shrinking /nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4/lib/libhdf5.so.103.0.0
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4/lib  /nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4/bin
patching script interpreter paths in /nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4
/nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/bz05mnzgipkkcvlr3l6avvh659ck7zrf-bash-4.4-p23/bin/sh"
/nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/bz05mnzgipkkcvlr3l6avvh659ck7zrf-bash-4.4-p23/bin/sh"
/nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/bz05mnzgipkkcvlr3l6avvh659ck7zrf-bash-4.4-p23/bin/sh"
/nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/bz05mnzgipkkcvlr3l6avvh659ck7zrf-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s4g14z82v2zx0537js021pa2cxxz72g9-hdf5-1.10.4...
```
