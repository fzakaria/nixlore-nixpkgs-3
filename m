From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32 -> 2.32.1
Date: Tue, 17 Jul 2018 04:13:17 +0000
Message-ID: <43646.c405454011@nixpkgs.nixlore.dev>
In-Reply-To: <43646@nixpkgs.nixlore.dev>
References: <43646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43646#issuecomment-405454011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43646&attempt_id=7fe14484-aa1c-4b0d-b9dc-98c5e4d0b7da)

Attempted: pkgsMusl.utillinux

Partial log (click to expand)
```
/nix/store/hbi6shzp028picwn2x7rcjnfq0gkd7kg-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/m38043hvgbmdfsrwg1dmgf3xj7xg6y29-bash-4.4-p23/bin/sh"
/nix/store/hbi6shzp028picwn2x7rcjnfq0gkd7kg-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/d6nkva576d2g9rgya74235dvssp5iws4-python-2.7.15/bin/python" to "/nix/store/d6nkva576d2g9rgya74235dvssp5iws4-python-2.7.15/bin/python"
checking for references to /build in /nix/store/hbi6shzp028picwn2x7rcjnfq0gkd7kg-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/vvd1vsb8gchv2srlrpa322cvx2sbbvr8-glib-2.56.0-devdoc
strip is /nix/store/9xzscgjlx45myl7dc47239wg0y98kc6d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vvd1vsb8gchv2srlrpa322cvx2sbbvr8-glib-2.56.0-devdoc
checking for references to /build in /nix/store/vvd1vsb8gchv2srlrpa322cvx2sbbvr8-glib-2.56.0-devdoc...
cannot build derivation '/nix/store/8kj2v3nfqdcisxi6x6k4gwchkzkrwld1-systemd-238.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fhmcl62x81fwqhpsy1x71044xc3l8rs1-util-linux-2.32.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fhmcl62x81fwqhpsy1x71044xc3l8rs1-util-linux-2.32.1.drv' failed
```
