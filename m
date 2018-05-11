From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 3.0.1 -> 3.1.0
Date: Fri, 11 May 2018 19:27:44 +0000
Message-ID: <40344.c388462865@nixpkgs.nixlore.dev>
In-Reply-To: <40344@nixpkgs.nixlore.dev>
References: <40344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40344#issuecomment-388462865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40344&attempt_id=04782675-96c5-483d-8a76-720f6540a709)

Attempted: openmpi

Partial log (click to expand)
```
shrinking /nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0/lib/libmpi.so.40.10.0
shrinking /nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0/lib/openmpi/libompi_dbg_msgq.so
shrinking /nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0/lib/libopen-rte.so.40.10.0
shrinking /nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0/lib/libopen-pal.so.40.10.0
gzipping man pages under /nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0/lib  /nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0/bin
patching script interpreter paths in /nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0
checking for references to /build in /nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0...
/nix/store/q8v548mprrclklw0nycwgv8cx8yih8jc-openmpi-3.1.0
```
