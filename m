From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.16.1 -> 0.17.1
Date: Sun, 16 Sep 2018 09:00:18 +0000
Message-ID: <46700.c421727382@nixpkgs.nixlore.dev>
In-Reply-To: <46700@nixpkgs.nixlore.dev>
References: <46700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46700#issuecomment-421727382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46700&attempt_id=c7365548-cd0b-4c69-84fc-2a2770cda5f8)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.2s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.5s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 19 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/yziylmm7zinsgx7xd6fwf1ma0jczhjgi-bazel-0.17.1
/nix/store/yziylmm7zinsgx7xd6fwf1ma0jczhjgi-bazel-0.17.1
```
