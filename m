From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcbuild refactor
Date: Mon, 09 Jul 2018 15:47:11 +0000
Message-ID: <43256.c403525652@nixpkgs.nixlore.dev>
In-Reply-To: <43256@nixpkgs.nixlore.dev>
References: <43256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43256#issuecomment-403525652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43256&attempt_id=ed026179-b13a-43ad-974e-fb7d171f4029)

Attempted: xcbuild

Partial log (click to expand)
```
building '/nix/store/cvxgvr63rna4zsbqkbzhwmdf12ys539j-SDKs.drv'...
building '/nix/store/q9678dx338xzn9k151zv2czcz9xmjl97-Platforms.drv'...
building '/nix/store/9bjjnxga50khbg3k476aviwrixlir7ac-xcrun.drv'...
building '/nix/store/917s1d885pyn5jk883q4pfvblxwyr290-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/rh4f9c9nnq7qc2c7b0923d49p8vimici-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/rh4f9c9nnq7qc2c7b0923d49p8vimici-xcodebuild-0.1.2-pre
/nix/store/rh4f9c9nnq7qc2c7b0923d49p8vimici-xcodebuild-0.1.2-pre/bin/xcrun: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/rh4f9c9nnq7qc2c7b0923d49p8vimici-xcodebuild-0.1.2-pre/bin/xcode-select: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rh4f9c9nnq7qc2c7b0923d49p8vimici-xcodebuild-0.1.2-pre...
/nix/store/rh4f9c9nnq7qc2c7b0923d49p8vimici-xcodebuild-0.1.2-pre
```
