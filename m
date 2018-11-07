From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: support tools/bazel workspace bootstrap scripts
Date: Wed, 07 Nov 2018 21:41:51 +0000
Message-ID: <49799.c436787581@nixpkgs.nixlore.dev>
In-Reply-To: <49799@nixpkgs.nixlore.dev>
References: <49799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49799#issuecomment-436787581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49799&attempt_id=05f77348-fd6e-45b4-928c-00d3357ce4f3)

Attempted: bazel

Partial log (click to expand)
```
INFO: Elapsed time: 4.005s, Critical Path: 3.39s
INFO: 9 processes: 9 processwrapper-sandbox.
INFO: Build completed successfully, 12 total actions
//examples/cpp:hello-success_test                                        PASSED in 0.1s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 12 total actions
/nix/store/52ly8jwapmf0j1fvnhybynn6rh650fqb-bazel-0.18.0
```
