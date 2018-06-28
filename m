From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 20:36:40 +0000
Message-ID: <39981.c401165293@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-401165293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39981&attempt_id=6093dda6-32ad-4b54-bdae-fa05907873fb)

Attempted: sage.lib

Partial log (click to expand)
```
/nix/store/0qrzsvyxyfif38jsjfcsrnyh31ajf63h-sage-src-8.2/src/bin/sage-upgrade: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0qrzsvyxyfif38jsjfcsrnyh31ajf63h-sage-src-8.2/src/bin/sage-list-experimental: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0qrzsvyxyfif38jsjfcsrnyh31ajf63h-sage-src-8.2/src/bin/sage-fix-pkg-checksums: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0qrzsvyxyfif38jsjfcsrnyh31ajf63h-sage-src-8.2/src/bin/sage-list-optional: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0qrzsvyxyfif38jsjfcsrnyh31ajf63h-sage-src-8.2/src/doc/common/update-python-inv.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0qrzsvyxyfif38jsjfcsrnyh31ajf63h-sage-src-8.2/bootstrap: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0qrzsvyxyfif38jsjfcsrnyh31ajf63h-sage-src-8.2/sage: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/0qrzsvyxyfif38jsjfcsrnyh31ajf63h-sage-src-8.2...
cannot build derivation '/nix/store/h2n1zi1lqy494c82ih4smyfa8qi4b2db-python2.7-sagelib-8.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/h2n1zi1lqy494c82ih4smyfa8qi4b2db-python2.7-sagelib-8.2.drv' failed
```
