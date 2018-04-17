From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agg: disable building of examples to fix build
Date: Tue, 17 Apr 2018 21:10:21 +0000
Message-ID: <39041.c382147412@nixpkgs.nixlore.dev>
In-Reply-To: <39041@nixpkgs.nixlore.dev>
References: <39041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39041#issuecomment-382147412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39041&attempt_id=13b918d1-810f-4c5c-9e7b-8f2c21c2b721)

Attempted: agg

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cq49x3m06qd9gsp6gf79nwm6vrhm626v-agg-2.5
shrinking /nix/store/cq49x3m06qd9gsp6gf79nwm6vrhm626v-agg-2.5/lib/libaggfontfreetype.so.2.0.4
shrinking /nix/store/cq49x3m06qd9gsp6gf79nwm6vrhm626v-agg-2.5/lib/libaggplatformsdl.so.2.0.4
shrinking /nix/store/cq49x3m06qd9gsp6gf79nwm6vrhm626v-agg-2.5/lib/libaggplatformX11.so.2.0.4
shrinking /nix/store/cq49x3m06qd9gsp6gf79nwm6vrhm626v-agg-2.5/lib/libagg.so.2.0.4
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cq49x3m06qd9gsp6gf79nwm6vrhm626v-agg-2.5/lib
patching script interpreter paths in /nix/store/cq49x3m06qd9gsp6gf79nwm6vrhm626v-agg-2.5
checking for references to /build in /nix/store/cq49x3m06qd9gsp6gf79nwm6vrhm626v-agg-2.5...
/nix/store/cq49x3m06qd9gsp6gf79nwm6vrhm626v-agg-2.5
```
