From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 4d5928e
Date: Tue, 11 Sep 2018 18:20:49 +0000
Message-ID: <46509.c420371160@nixpkgs.nixlore.dev>
In-Reply-To: <46509@nixpkgs.nixlore.dev>
References: <46509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46509#issuecomment-420371160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46509&attempt_id=25359da0-e753-4979-b283-cb26563df962)

Attempted: bazel-watcher

Partial log (click to expand)
```
Building: no action
Building: no action
INFO: SHA256 (https://codeload.github.com/google/protobuf/zip/48cb18e5c419ddd23d9badcfe4e9df7bde1979b2) = b6b42f90c60b54732f764ae875623a9b05e6eede064173c36c6fea12dd376cdd
Building: no action
Building: no action
Building: no action
installing
fixed-output derivation produced path '/nix/store/gqiirz9zc61fqbb15r1ydm8ijghg2a6c-bazel-watcher-2018-09-09-deps' with sha256 hash '195p83q27vrc9xh47j7h0cy7kjn49g2ppym6p9daycfprfmwn603' instead of the expected hash '0m7sjlbhg3p3l3mhs5smd28mj3zyzf6jrk3dgg0mjfb3zwfnfz32'
cannot build derivation '/nix/store/h9014x570wabs2ik44mpnkw8zav61f1l-bazel-watcher-2018-09-09.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h9014x570wabs2ik44mpnkw8zav61f1l-bazel-watcher-2018-09-09.drv' failed
```
