From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel patch perl
Date: Tue, 21 Aug 2018 12:32:51 +0000
Message-ID: <45428.c414657627@nixpkgs.nixlore.dev>
In-Reply-To: <45428@nixpkgs.nixlore.dev>
References: <45428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45428#issuecomment-414657627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45428&attempt_id=cc54e16a-8f26-4128-aeb6-ba6836c6c815)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.1s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 20 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/9akfj738h56c6a87rk69s6k31ly0zglc-bazel-0.15.2
/nix/store/9akfj738h56c6a87rk69s6k31ly0zglc-bazel-0.15.2
```
