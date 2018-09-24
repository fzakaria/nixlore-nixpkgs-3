From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ycmd for go 1.11
Date: Mon, 24 Sep 2018 06:46:49 +0000
Message-ID: <47254.c423888036@nixpkgs.nixlore.dev>
In-Reply-To: <47254@nixpkgs.nixlore.dev>
References: <47254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47254#issuecomment-423888036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47254&attempt_id=7b3c7a48-cef2-49bd-8093-b70838a80a10)

Attempted: ycmd

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20/lib  /nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20/bin
patching script interpreter paths in /nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20
/nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20/lib/ycmd/third_party/python-future/check_rst.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20/lib/ycmd/third_party/parso/deploy-master.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20/lib/ycmd/third_party/bottle/test/travis_setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20/lib/ycmd/third_party/bottle/docs/_locale/update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20/lib/ycmd/third_party/jedi/travis_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20/lib/ycmd/third_party/jedi/deploy-master.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20...
/nix/store/c0ihqxhw1z8g3m0p2l0sr2zc72diy4bv-ycmd-2018-09-20
```
