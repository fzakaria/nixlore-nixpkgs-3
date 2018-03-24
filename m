From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Sat, 24 Mar 2018 20:42:15 +0000
Message-ID: <37608.c375923458@nixpkgs.nixlore.dev>
In-Reply-To: <37608@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#issuecomment-375923458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37608&attempt_id=25c18b49-57c9-44ae-b4db-687e784ca9bb)

Attempted: bazel

Partial log (click to expand)
```
Target //src:bazel failed to build
[6 / 177] no action

INFO: Elapsed time: 5.008s, Critical Path: 0.07s
[6 / 177] no action

FAILED: Build did NOT complete successfully


ERROR: Could not build Bazel
builder for ‘/nix/store/qi5r9dr1xg5ryz972nkif7hwm7d434qr-bazel-0.10.1.drv’ failed with exit code 1
error: build of ‘/nix/store/qi5r9dr1xg5ryz972nkif7hwm7d434qr-bazel-0.10.1.drv’ failed
```
