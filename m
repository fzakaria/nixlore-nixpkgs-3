From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.13
Date: Sun, 24 Jun 2018 16:59:39 +0000
Message-ID: <40525.c399770999@nixpkgs.nixlore.dev>
In-Reply-To: <40525@nixpkgs.nixlore.dev>
References: <40525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-399770999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40525&attempt_id=17e8a5dd-e242-48a1-bc4e-8c61ac40f4ed)

Attempted: bazel

Partial log (click to expand)
```
./tools/test/collect_coverage.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/46y32j94pm0cz6ygywb3wxxj0fdbqj13-bash/bin/bash -x"
./tools/test/test-setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/46y32j94pm0cz6ygywb3wxxj0fdbqj13-bash/bin/bash"
configuring
no configure script, doing nothing
building
Building Bazel from scratch....../usr/bin/xcrun clang -fobjc-arc -framework CoreServices -framework Foundation -o /tmp/bazel_jHWExtEd/archive/_embedded_binaries/xcode-locator tools/osx/xcode_locator.m
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
/nix/store/7amnc2662p390bgzj6c0snylj19vxmj2-stdenv-darwin/setup: line 1291: ./output/bazel: No such file or directory
builder for '/nix/store/skpwcblpi077b7zw26mm0jqmlznsw8d9-bazel-0.13.0.drv' failed with exit code 127
[31;1merror:[0m build of '/nix/store/skpwcblpi077b7zw26mm0jqmlznsw8d9-bazel-0.13.0.drv' failed
```
