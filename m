From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Sat, 07 Jul 2018 03:10:22 +0000
Message-ID: <43018.c403184426@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403184426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43018&attempt_id=6d2584ea-f478-4ce3-9ce7-e4c7e4eac0d6)

Attempted: bazel-deps

Partial log (click to expand)
```
+ cd /build/output/external
+ rm -rf /build/output/external/io_bazel_rules_scala /build/output/external/io_bazel_rules_scala
+ git clone git://github.com/bazelbuild/rules_scala /build/output/external/io_bazel_rules_scala
Cloning into '/build/output/external/io_bazel_rules_scala'...
fatal: Unable to look up github.com (port 9418) (Name or service not known)
INFO: Elapsed time: 2.334s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (0 packages loaded)
builder for '/nix/store/ygpv94yyny7w0sh307l82fmwcp13zfmi-bazel-deps-2018-05-31.drv' failed with exit code 1
error: build of '/nix/store/ygpv94yyny7w0sh307l82fmwcp13zfmi-bazel-deps-2018-05-31.drv' failed
```
