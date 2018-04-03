From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Tue, 03 Apr 2018 20:59:12 +0000
Message-ID: <37608.c378397288@nixpkgs.nixlore.dev>
In-Reply-To: <37608@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#issuecomment-378397288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37608&attempt_id=b559839e-588b-4dc3-b1bd-36a7215c4919)

Attempted: bazel

Partial log (click to expand)
```
    Linking third_party/protobuf/3.4.0/libprotobuf.a [for host]; 0s local
Target //src:bazel failed to build
[32m[270 / 298][0m no action
[32mINFO: [0mElapsed time: 253.583s, Critical Path: 45.79s
[32m[270 / 298][0m no action
[31m[1mFAILED:[0m Build did NOT complete successfully
[0m
ERROR: Could not build Bazel
builder for '/nix/store/nygjcxa5y2n0xascw1n913fjbfz874d7-bazel-0.11.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/nygjcxa5y2n0xascw1n913fjbfz874d7-bazel-0.11.1.drv' failed
```
