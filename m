From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.3 -> 0.2.8
Date: Sun, 14 Oct 2018 02:41:18 +0000
Message-ID: <48350.c429591587@nixpkgs.nixlore.dev>
In-Reply-To: <48350@nixpkgs.nixlore.dev>
References: <48350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48350#issuecomment-429591587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48350&attempt_id=d3b4ca6c-4ef9-4a90-977d-8c6583594762)

Attempted: toxvpn, qtox, ratox, utox, toxic

Partial log (click to expand)
```
gzipping man pages under /nix/store/7m7dlvba2frnqq2znq223sfrhiflalpy-utox-0.17.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7m7dlvba2frnqq2znq223sfrhiflalpy-utox-0.17.0/bin
patching script interpreter paths in /nix/store/7m7dlvba2frnqq2znq223sfrhiflalpy-utox-0.17.0
checking for references to /build in /nix/store/7m7dlvba2frnqq2znq223sfrhiflalpy-utox-0.17.0...
/nix/store/mlsm4qp1f4avivh6z1aw099simcjzyh8-toxvpn-2018-04-17
/nix/store/83pila19acknbvim23cc6iwpcai4dbv1-qtox-1.16.3
/nix/store/75jpjz0hs3cs3d62pqjwh2p2vv49angv-ratox-0.4.20180303
/nix/store/7m7dlvba2frnqq2znq223sfrhiflalpy-utox-0.17.0
/nix/store/7z9bl0q6z1dpikkvicnclffgsvdk0y3y-toxic-0.8.2
```
