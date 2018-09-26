From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paxctl: Fix darwin and cross and use for linux cross
Date: Wed, 26 Sep 2018 17:27:37 +0000
Message-ID: <47395.c424802137@nixpkgs.nixlore.dev>
In-Reply-To: <47395@nixpkgs.nixlore.dev>
References: <47395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47395#issuecomment-424802137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47395&attempt_id=e246a044-f9cd-4427-a09c-5d859526b08e)

Attempted: paxctl

Partial log (click to expand)
```
  'set offload_additional_lib_paths ""'
mv libgomp-test-support.exp.tmp libgomp-test-support.exp
make[5]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libgomp/testsuite'
make[5]: Entering directory '/build/build/x86_64-unknown-linux-gnu/libgomp'
makeinfo --split-size=5000000 --split-size=5000000 --split-size=5000000  -I ../../../gcc-7.3.0/libgomp/../gcc/doc/include -I ../../../gcc-7.3.0/libgomp -o libgomp.info ../../../gcc-7.3.0/libgomp/libgomp.texi
building of '/nix/store/6k0cqjs9ry1d414f0bsxislbh3aw80m2-gcc-7.3.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/5a87nz73sh1rl7z521cnimmqs4rp5ky7-bootstrap-stage4-gcc-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2sslpprdd0yd92n5d59czwij1gm7cm3h-bootstrap-stage4-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bzbkbz3adv10686qq1h25m9zrs7gddpv-paxctl-0.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bzbkbz3adv10686qq1h25m9zrs7gddpv-paxctl-0.9.drv' failed
```
