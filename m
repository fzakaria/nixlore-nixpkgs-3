From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.10.1 -> 0.11.1
Date: Sat, 31 Mar 2018 20:22:05 +0000
Message-ID: <38254.c377720598@nixpkgs.nixlore.dev>
In-Reply-To: <38254@nixpkgs.nixlore.dev>
References: <38254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38254#issuecomment-377720598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38254&attempt_id=d6518f7e-84d3-4f7a-a962-e4a000ec1cf6)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.0s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
installing
post-installation fixup
patching script interpreter paths in /nix/store/8hy1wwpg9anj8miq3dwld8hvx1bzdjdk-bazel-0.11.1
checking for references to /tmp in /nix/store/8hy1wwpg9anj8miq3dwld8hvx1bzdjdk-bazel-0.11.1...
/nix/store/8hy1wwpg9anj8miq3dwld8hvx1bzdjdk-bazel-0.11.1
```
