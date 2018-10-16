From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.17.1 -> 0.18.0
Date: Tue, 16 Oct 2018 10:08:34 +0000
Message-ID: <48492.c430180558@nixpkgs.nixlore.dev>
In-Reply-To: <48492@nixpkgs.nixlore.dev>
References: <48492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48492#issuecomment-430180558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48492&attempt_id=2624bc82-99c1-4f5c-b89b-03a249a07de8)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.1s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 19 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/hkdqpmqzigpjy4bmx0yd3xyvcrrq2gv2-bazel-0.18.0
/nix/store/hkdqpmqzigpjy4bmx0yd3xyvcrrq2gv2-bazel-0.18.0
```
