From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.13
Date: Sun, 24 Jun 2018 17:10:40 +0000
Message-ID: <40525.c399771776@nixpkgs.nixlore.dev>
In-Reply-To: <40525@nixpkgs.nixlore.dev>
References: <40525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-399771776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40525&attempt_id=13676d4b-504c-4fb3-965d-9a7b5c04b6b8)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.0s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.2s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
installing
post-installation fixup
patching script interpreter paths in /nix/store/jh7xc1qbf4by5cqnqxgiafvwfwqbyish-bazel-0.13.0
checking for references to /tmp in /nix/store/jh7xc1qbf4by5cqnqxgiafvwfwqbyish-bazel-0.13.0...
/nix/store/jh7xc1qbf4by5cqnqxgiafvwfwqbyish-bazel-0.13.0
```
