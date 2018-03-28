From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Wed, 28 Mar 2018 19:30:18 +0000
Message-ID: <37608.c377007657@nixpkgs.nixlore.dev>
In-Reply-To: <37608@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#issuecomment-377007657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37608&attempt_id=a4307a0b-858c-44ce-b38f-e7778cbb1cbd)

Attempted: bazel

Partial log (click to expand)
```
    [Sched] Linking third_party/zlib/libzlib.a
Target //src:bazel failed to build
[32m[687 / 952][0m no action
[32mINFO: [0mElapsed time: 311.403s, Critical Path: 182.49s
[32m[687 / 952][0m no action
[31m[1mFAILED:[0m Build did NOT complete successfully
[0m
ERROR: Could not build Bazel
builder for '/nix/store/61nlfs2w8xv3r1ahgxx5nmjwi9c9brch-bazel-0.10.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/61nlfs2w8xv3r1ahgxx5nmjwi9c9brch-bazel-0.10.1.drv' failed
```
