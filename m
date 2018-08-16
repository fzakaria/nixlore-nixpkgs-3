From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: patch runfiles.bash to include defaultShellPath in PATH
Date: Thu, 16 Aug 2018 21:07:59 +0000
Message-ID: <44079.c413685287@nixpkgs.nixlore.dev>
In-Reply-To: <44079@nixpkgs.nixlore.dev>
References: <44079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44079#issuecomment-413685287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44079&attempt_id=1b4d12f0-05e0-44df-8cd3-eebaf4d3cf19)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.1s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.5s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 20 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/mlf1c0xxgbjpa4bsf5gf3q9pf4fjvfv6-bazel-0.15.2
/nix/store/mlf1c0xxgbjpa4bsf5gf3q9pf4fjvfv6-bazel-0.15.2
```
