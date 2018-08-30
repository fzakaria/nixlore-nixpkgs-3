From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Re-add reverted Nix 2 syntax features
Date: Thu, 30 Aug 2018 17:31:46 +0000
Message-ID: <37693.c417402556@nixpkgs.nixlore.dev>
In-Reply-To: <37693@nixpkgs.nixlore.dev>
References: <37693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37693#issuecomment-417402556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37693&attempt_id=61286316-00dc-4d3c-aae9-2a7fcdb294bd)

Attempted: gmic

Partial log (click to expand)
```
fi
make[2]: Leaving directory '/build/gimp-2.10.6/po-script-fu'
Making check in po-tips
make[2]: Entering directory '/build/gimp-2.10.6/po-tips'
INTLTOOL_EXTRACT=/nix/store/sl4dzhivg3ibmqhlcb8z30smi21hk3dw-intltool-0.51.0/bin/intltool-extract srcdir=. /nix/store/sl4dzhivg3ibmqhlcb8z30smi21hk3dw-intltool-0.51.0/bin/intltool-update --gettext-package gimp20-tips --pot
rm -f missing notexist
srcdir=. /nix/store/sl4dzhivg3ibmqhlcb8z30smi21hk3dw-intltool-0.51.0/bin/intltool-update -m
building of '/nix/store/plpggms7ddvglwf1k7qlcjrsfsq6nzqm-gimp-2.10.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qcnvy9pj4pc8pk324izi0vby7xkdwcim-gmic-2.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qcnvy9pj4pc8pk324izi0vby7xkdwcim-gmic-2.2.2.drv' failed
```
