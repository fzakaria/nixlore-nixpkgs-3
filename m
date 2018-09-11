From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 4d5928e
Date: Tue, 11 Sep 2018 17:01:35 +0000
Message-ID: <46509.c420346051@nixpkgs.nixlore.dev>
In-Reply-To: <46509@nixpkgs.nixlore.dev>
References: <46509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46509#issuecomment-420346051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46509&attempt_id=99e92835-ad6c-4c3b-9545-6ead79bbe614)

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
fixed-output derivation produced path '/nix/store/zclclnn1rq4ha7kqqqk7vq12p2bb7kvq-bazel-watcher-2018-09-09-deps' with sha256 hash '0p0661p5d9fyba88isgyb81zzap5f4fjrydpkrknm25hgw2b2dvm' instead of the expected hash '158xsci1g7nq6wif1dkbfqg6m24h68jg7vaw7klzd67ml1y2fay6'
cannot build derivation '/nix/store/2drf0kxcj138fmx8lrwsi85bvcxpcvvc-bazel-watcher-2018-09-09.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2drf0kxcj138fmx8lrwsi85bvcxpcvvc-bazel-watcher-2018-09-09.drv' failed
```
