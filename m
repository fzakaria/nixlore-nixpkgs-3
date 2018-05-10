From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Thu, 10 May 2018 22:10:56 +0000
Message-ID: <40040.c388201424@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-388201424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=4a7f41c5-f579-4ea9-9b47-f013cb6cc5b5)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/3kazm2nx9przqn88xspzih0mxdj49z88-findutils-4.6.0/libexec  /nix/store/3kazm2nx9przqn88xspzih0mxdj49z88-findutils-4.6.0/bin
checking for references to /build in /nix/store/3kazm2nx9przqn88xspzih0mxdj49z88-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/9dszx6qhgyvdqrq8qbdl175jiqpngl1v-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/9dszx6qhgyvdqrq8qbdl175jiqpngl1v-findutils-4.6.0-info...
building '/nix/store/18m9q1ryiydcqd8bxhn6lqagzshq6vl2-stdenv-linux.drv'...
building '/nix/store/5cy6x2zng00xxbczhxmpxq5arvxgmxn9-gnu-config-2016-12-31.drv'...
/nix/store/yyk0k61pkajzgw99xld2ckr7y1xsbr0f-binutils-wrapper-2.30
/nix/store/1c85lmnvq20f5yq91dpzaw9sa2pyyj8f-gnu-config-2016-12-31
```
