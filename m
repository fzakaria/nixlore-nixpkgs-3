From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq fix darwin build
Date: Mon, 30 Jul 2018 14:36:11 +0000
Message-ID: <44228.c408885813@nixpkgs.nixlore.dev>
In-Reply-To: <44228@nixpkgs.nixlore.dev>
References: <44228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44228#issuecomment-408885813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44228&attempt_id=c481dd13-99a7-4621-9c62-5a830ffe6648)

Attempted: jq

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/m8hmsfnc38y9ziy2l2bq3zwzg1i9rmxx-jq-1.5-man
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/m1kchbv3xmyycv0yqdmfzr1svs0c41kn-jq-1.5-dev
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9mlp47a35sb3h5371z2glga3vvv23db-jq-1.5-lib/lib
patching script interpreter paths in /nix/store/l9mlp47a35sb3h5371z2glga3vvv23db-jq-1.5-lib
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/nwkxs5f2rxikf2qdnn88ikmv6aqiz2nj-jq-1.5
running install tests
/nix/store/s2pd9l8mqhlk8mz019kifm6i1j5166z1-jq-1.5-bin
```
