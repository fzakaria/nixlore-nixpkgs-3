From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 4d5928e
Date: Wed, 12 Sep 2018 17:55:39 +0000
Message-ID: <46509.c420740709@nixpkgs.nixlore.dev>
In-Reply-To: <46509@nixpkgs.nixlore.dev>
References: <46509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46509#issuecomment-420740709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46509&attempt_id=4368cc3f-649a-4044-9016-27d4ad1452b2)

Attempted: bazel-deps, bazel-watcher

Partial log (click to expand)
```
Building: no action
Building: no action
Building: no action
Building: no action
Building: no action
Building: no action
installing
fixed-output derivation produced path '/nix/store/s6jlc348f7zry427zd68p8r1j3b418bj-bazel-deps-2018-08-16-deps' with sha256 hash '1myamfsw63chrr6fnayjam84jxs1r91fw3zxzjm6a91qa58ls5fy' instead of the expected hash '1hzgxly27qyan2vjrsd55f17k0gvnihclm45cgj6i5i45yh1j86w'
cannot build derivation '/nix/store/p42gi72whv5jr6d4027mbd6i8sibsxsz-bazel-deps-2018-08-16.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p42gi72whv5jr6d4027mbd6i8sibsxsz-bazel-deps-2018-08-16.drv' failed
```
