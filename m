From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openra:_20181215_->_20190314=E2=80=A6?=
Date: Mon, 20 May 2019 01:35:44 +0000
Message-ID: <61730.c493812412@nixpkgs.nixlore.dev>
In-Reply-To: <61730@nixpkgs.nixlore.dev>
References: <61730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61730#issuecomment-493812412
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809 @msteen @rardiol building `openraPackages.engines.bleed` fails when I build locally:
```
~/nixpkgs> nix-build -A openraPackages.engines.bleed
these derivations will be built:
  /nix/store/bmwmbb5rw0xy9l92r3qp2g8dmwr1205a-openra-bleed-07dc2a1.drv
building '/nix/store/bmwmbb5rw0xy9l92r3qp2g8dmwr1205a-openra-bleed-07dc2a1.drv'...
unpacking sources
unpacking source archive /nix/store/92ab04n0wz5kfcfjmx8zp63by3c7mb7v-source
source root is source
patching sources
configuring
building
build flags: SHELL=/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash prefix=\$\(out\) DEBUG=false default man-page
make: *** No rule to make target 'default'.  Stop.
builder for '/nix/store/bmwmbb5rw0xy9l92r3qp2g8dmwr1205a-openra-bleed-07dc2a1.drv' failed with exit code 2
error: build of '/nix/store/bmwmbb5rw0xy9l92r3qp2g8dmwr1205a-openra-bleed-07dc2a1.drv' failed
```
Any thoughts?
