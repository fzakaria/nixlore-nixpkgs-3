From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 22:00:17 +0000
Message-ID: <43719.c406087727@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-406087727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=83529606-9368-4b6e-bf59-f6dd9256ee4b)

Attempted: npth

Partial log (click to expand)
```
make: *** [Makefile:1186: check-am] Error 2
builder for '/nix/store/hka2xa1psa0igy5vkqmw18hk7hhm7s3v-dejagnu-1.6.drv' failed with exit code 2
cannot build derivation '/nix/store/104xcnfk39216qskh5vasndjn6ihqw9x-libffi-3.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/84nwsprh4bwlhwskcvh5anahm1qzf3lh-llvm-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c9ih8fics2wh9xxhr3mcq90q2v2v4b0i-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v39hml5vf2mpasvb5r0vab6gh65r0yfy-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r0mzxrq00d99vbaabmdvha09hpynzi3p-clang-wrapper-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7waqnglmdkjd9zh96f7fqjppyvw3b8ln-stdenv-darwin.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/z3qp0pcvhavph0lknpqxnxd44p90lq61-npth-1.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/z3qp0pcvhavph0lknpqxnxd44p90lq61-npth-1.6.drv' failed
```
