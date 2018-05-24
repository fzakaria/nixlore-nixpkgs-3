From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Apply patches from 2.30 branch
Date: Thu, 24 May 2018 18:47:41 +0000
Message-ID: <41042.c391820131@nixpkgs.nixlore.dev>
In-Reply-To: <41042@nixpkgs.nixlore.dev>
References: <41042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41042#issuecomment-391820131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41042&attempt_id=6c6afc1e-f77c-4524-9433-f4e566d56562)

Attempted: binutils

Partial log (click to expand)
```
cannot build derivation '/nix/store/b8i5pfq6x7p84sh06d6p6a89ysajqql5-attr-2.4.47.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lw7f8xp04aanpm72smrn6y3h22k5q6q4-bash-4.4-p19.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jwjj34vabcmflg251zi7q406zixw1b04-binutils-2.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cfnpxjslikdrgah4iq0fljgkm42c843d-pcre-8.41.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7a199p4pq6pig90l6wbp1igjsy1ndlph-xz-5.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sfc6idxsy7lqx99qy5ia5sda002wr51i-acl-2.2.52.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n24qh0i7dg58fkdfy44kqima70j0in67-gnugrep-3.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0da9d3vbxnm0hxvr5slncl08jbz15vd4-coreutils-8.29.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/il0724pq5sy9hdyp99i5r46i1h0zrdqa-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
error: build of '/nix/store/il0724pq5sy9hdyp99i5r46i1h0zrdqa-binutils-wrapper-2.30.drv' failed
```
