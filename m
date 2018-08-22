From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.2 -> 5.2.3
Date: Wed, 22 Aug 2018 22:06:29 +0000
Message-ID: <45486.c415197184@nixpkgs.nixlore.dev>
In-Reply-To: <45486@nixpkgs.nixlore.dev>
References: <45486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45486#issuecomment-415197184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45486&attempt_id=a68a3fd8-3fe8-4d39-ba4f-ce3a4ac29ca5)

Attempted: grafana

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q2n71r7x8zcqqd816idvx37bjgwa350v-grafana-5.2.3-bin
shrinking /nix/store/q2n71r7x8zcqqd816idvx37bjgwa350v-grafana-5.2.3-bin/bin/grafana-cli
shrinking /nix/store/q2n71r7x8zcqqd816idvx37bjgwa350v-grafana-5.2.3-bin/bin/build
shrinking /nix/store/q2n71r7x8zcqqd816idvx37bjgwa350v-grafana-5.2.3-bin/bin/grafana-server
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/q2n71r7x8zcqqd816idvx37bjgwa350v-grafana-5.2.3-bin/bin
patching script interpreter paths in /nix/store/q2n71r7x8zcqqd816idvx37bjgwa350v-grafana-5.2.3-bin
checking for references to /build in /nix/store/q2n71r7x8zcqqd816idvx37bjgwa350v-grafana-5.2.3-bin...
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
```
