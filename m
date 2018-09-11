From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 4d5928e
Date: Tue, 11 Sep 2018 05:59:24 +0000
Message-ID: <46509.c420156282@nixpkgs.nixlore.dev>
In-Reply-To: <46509@nixpkgs.nixlore.dev>
References: <46509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46509#issuecomment-420156282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46509&attempt_id=515f3616-116f-49dd-b0d5-c42203fc4575)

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
fixed-output derivation produced path '/nix/store/i423a4q0rsxw3jyslz1mfm41i5m1sq4j-bazel-watcher-2018-09-09-deps' with sha256 hash '0xc9dp41p9ipx891nz5c1mp3mplk71ph20yl3vcpvgpj4111lwb7' instead of the expected hash '1c1nplw4ziavp7yc66cdq7wsrlq2qqhih89cc04n45sbcmh90ynm'
cannot build derivation '/nix/store/5kf8ah3px8qs3bh9i8dfssv0ds6a93v0-bazel-watcher-2018-09-09.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5kf8ah3px8qs3bh9i8dfssv0ds6a93v0-bazel-watcher-2018-09-09.drv' failed
```
