From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: 1.10.2 -> 1.10.3
Date: Fri, 24 Aug 2018 12:11:08 +0000
Message-ID: <45572.c415740576@nixpkgs.nixlore.dev>
In-Reply-To: <45572@nixpkgs.nixlore.dev>
References: <45572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45572#issuecomment-415740576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45572&attempt_id=03081b5d-e072-4577-80dd-91b03f036d62)

Attempted: hdf5-threadsafe

Partial log (click to expand)
```
shrinking /nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3/lib/libhdf5.so.103.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3/lib  /nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3/bin
patching script interpreter paths in /nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3
/nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3...
/nix/store/qjkc7i6rfnf265y2kr2q48scga4prmxv-hdf5-1.10.3
```
