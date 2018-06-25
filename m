From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: Don't hardcode build tools
Date: Mon, 25 Jun 2018 10:19:35 +0000
Message-ID: <42552.c399903763@nixpkgs.nixlore.dev>
In-Reply-To: <42552@nixpkgs.nixlore.dev>
References: <42552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42552#issuecomment-399903763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42552&attempt_id=fee22634-5235-4a83-9d87-04836580a899)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.1s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
installing
post-installation fixup
patching script interpreter paths in /nix/store/psgm0mahw6kbn8x9yi1c0nzxyb988li4-bazel-0.13.0
checking for references to /tmp in /nix/store/psgm0mahw6kbn8x9yi1c0nzxyb988li4-bazel-0.13.0...
/nix/store/psgm0mahw6kbn8x9yi1c0nzxyb988li4-bazel-0.13.0
```
