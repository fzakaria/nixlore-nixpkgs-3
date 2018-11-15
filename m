From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5-threadsafe: 1.10.3 -> 1.10.4
Date: Thu, 15 Nov 2018 15:46:30 +0000
Message-ID: <50100.c439086292@nixpkgs.nixlore.dev>
In-Reply-To: <50100@nixpkgs.nixlore.dev>
References: <50100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50100#issuecomment-439086292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50100&attempt_id=83e7be40-8d88-416c-ae3c-0308b5fc3161)

Attempted: hdf5, hdf5-threadsafe

Partial log (click to expand)
```
shrinking /nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4/bin/h5diff
shrinking /nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4/lib/libhdf5.so.103.0.0
strip is /nix/store/cr415sky7bmrpyp63adqhaaslj83b15w-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4/lib  /nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4/bin
patching script interpreter paths in /nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4
/nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/9nyxsx4mj2yv81br7dyi4a9y2k7q7y3q-bash-4.4-p23/bin/sh"
/nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/9nyxsx4mj2yv81br7dyi4a9y2k7q7y3q-bash-4.4-p23/bin/sh"
/nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/9nyxsx4mj2yv81br7dyi4a9y2k7q7y3q-bash-4.4-p23/bin/sh"
/nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/9nyxsx4mj2yv81br7dyi4a9y2k7q7y3q-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/w2ba2lq2g7h31xcbb2qss5dwliqbvx9f-hdf5-1.10.4...
```
