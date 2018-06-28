From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Thu, 28 Jun 2018 20:26:46 +0000
Message-ID: <42735.c401162549@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-401162549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42735&attempt_id=444eee8e-66e3-457d-88f2-6dae64d78182)

Attempted: bazel

Partial log (click to expand)
```
Analyzing: target //scripts:bash_completion (2 packages loaded)
Analyzing: target //scripts:bash_completion (54 packages loaded)
ERROR: /build/tools/android/BUILD:182:1: no such package '@desugar_jdk_libs//': Error downloading [https://github.com/google/desugar_jdk_libs/archive/f5e6d80c6b4ec6b0a46603f72b015d45cf3c11cd.zip] to /tmp/.bazel/7b7747ec045ae606eb720a1222f56098/external/desugar_jdk_libs/f5e6d80c6b4ec6b0a46603f72b015d45cf3c11cd.zip: Unknown host: github.com and referenced by '//tools/android:desugar_jdk_libs'
ERROR: Analysis of target '//scripts:bash_completion' failed; build aborted: Analysis failed
INFO: Elapsed time: 3.540s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (133 packages loaded)
FAILED: Build did NOT complete successfully (133 packages loaded)
builder for '/nix/store/wz99blk3qqdnfx4l7cdwfqpvs0gbqv83-bazel-0.15.0.drv' failed with exit code 1
error: build of '/nix/store/wz99blk3qqdnfx4l7cdwfqpvs0gbqv83-bazel-0.15.0.drv' failed
```
