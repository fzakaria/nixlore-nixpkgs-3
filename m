From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 0.5.0
Date: Tue, 02 Oct 2018 16:46:43 +0000
Message-ID: <47448.c426346606@nixpkgs.nixlore.dev>
In-Reply-To: <47448@nixpkgs.nixlore.dev>
References: <47448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47448#issuecomment-426346606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47448&attempt_id=17b38752-b01e-4cd8-a8b3-b0343d718f2c)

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
fixed-output derivation produced path '/nix/store/bp7540dm0hyy5cq8v2ffqidzy4kc4r4g-bazel-watcher-0.5.0-deps' with sha256 hash '1z25mgicbpiyc67xq8m93ysjrnh7f1nak4mwcxh5wf155imbxqxp' instead of the expected hash '1iyjvibvlwg980p7nizr6x5v31dyp4a344f0xn839x393583k59d'
cannot build derivation '/nix/store/ykcxdffb7s97lqqjrr7rl24ib2gbm2j9-bazel-watcher-0.5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ykcxdffb7s97lqqjrr7rl24ib2gbm2j9-bazel-watcher-0.5.0.drv' failed
```
