From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180922 -> 20181022
Date: Fri, 26 Oct 2018 21:05:59 +0000
Message-ID: <49193.c433543369@nixpkgs.nixlore.dev>
In-Reply-To: <49193@nixpkgs.nixlore.dev>
References: <49193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49193#issuecomment-433543369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49193&attempt_id=5286be19-598e-4377-bf33-d62541202bcd)

Attempted: parallel

Partial log (click to expand)
```
cannot build derivation '/nix/store/83jx134wjgnkhki0d56ybssd6g85qmqn-developer_cmds-osx-10.11.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fq13nhkfn1449x1h9xjb4hqpzz2c5hl7-libutil-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/84ghsfm8m4nhxcszp6ai1fx67kp4grrp-Librpcsvc-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zzqgv90nsn1ymh9sfckc767xxkkfn4cj-top-osx-10.11.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/r5a94y1b283sag51q93cvfnw2g7rrrrb-system_cmds-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/5hybqjaabs1g6j20asa7grjivfzj56ip-top-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7gp3kvsk86hzbnlihp5d5jxwp18738q9-sysctl-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/x2y41w2jj1z9vynzvzyjcnd4fmpdxkv1-procps-1003.1-2008.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/xpri8kjy662csd23y8s2p457j60dv9m7-parallel-20181022.drv': 6 dependencies couldn't be built
error: build of '/nix/store/xpri8kjy662csd23y8s2p457j60dv9m7-parallel-20181022.drv' failed
```
