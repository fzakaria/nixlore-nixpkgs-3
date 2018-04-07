From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: 1.10.1 -> 1.10.2
Date: Sat, 07 Apr 2018 16:13:52 +0000
Message-ID: <38553.c379480747@nixpkgs.nixlore.dev>
In-Reply-To: <38553@nixpkgs.nixlore.dev>
References: <38553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38553#issuecomment-379480747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38553&attempt_id=515e9dfb-b4bc-4425-8d7e-b226014bb431)

Attempted: hdf5-threadsafe

Partial log (click to expand)
```
shrinking /nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2/lib/libhdf5.so.101.1.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2/lib  /nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2/bin
patching script interpreter paths in /nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2
/nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2...
/nix/store/v0aapppq3pj6ln05sg4ncrfpf2c2i5r5-hdf5-1.10.2
```
