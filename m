From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: 1.10.1 -> 1.10.2
Date: Sat, 07 Apr 2018 16:00:08 +0000
Message-ID: <38553.c379479791@nixpkgs.nixlore.dev>
In-Reply-To: <38553@nixpkgs.nixlore.dev>
References: <38553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38553#issuecomment-379479791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38553&attempt_id=e82b10c0-48e4-49bd-9e7c-85fcdb5bf848)

Attempted: hdf5-threadsafe

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-hdf5-1.10.2.drv-0/hdf5-1.10.2/examples'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cxfd4r69askcd950ydkaw1z5r902na79-hdf5-1.10.2/lib  /nix/store/cxfd4r69askcd950ydkaw1z5r902na79-hdf5-1.10.2/bin
patching script interpreter paths in /nix/store/cxfd4r69askcd950ydkaw1z5r902na79-hdf5-1.10.2
/nix/store/cxfd4r69askcd950ydkaw1z5r902na79-hdf5-1.10.2/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/cxfd4r69askcd950ydkaw1z5r902na79-hdf5-1.10.2/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/cxfd4r69askcd950ydkaw1z5r902na79-hdf5-1.10.2/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/cxfd4r69askcd950ydkaw1z5r902na79-hdf5-1.10.2/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/cxfd4r69askcd950ydkaw1z5r902na79-hdf5-1.10.2
```
