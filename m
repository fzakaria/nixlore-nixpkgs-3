From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add upstream patch of perl replacement
Date: Tue, 28 Aug 2018 12:03:59 +0000
Message-ID: <45702.c416558946@nixpkgs.nixlore.dev>
In-Reply-To: <45702@nixpkgs.nixlore.dev>
References: <45702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45702#issuecomment-416558946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45702&attempt_id=0907b9c5-30fd-41c7-beb9-fe934d2306b6)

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
patching script interpreter paths in /nix/store/7l9wkhmbipnh0rkqyj5v8hrm7q710vb9-bazel-0.16.0
/nix/store/7l9wkhmbipnh0rkqyj5v8hrm7q710vb9-bazel-0.16.0
```
