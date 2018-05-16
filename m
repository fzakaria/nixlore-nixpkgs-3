From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.13
Date: Wed, 16 May 2018 16:46:54 +0000
Message-ID: <40525.c389587938@nixpkgs.nixlore.dev>
In-Reply-To: <40525@nixpkgs.nixlore.dev>
References: <40525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-389587938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40525&attempt_id=1f15eaf4-e30c-4a29-8e0b-83cbbb965bd6)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.1s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.2s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
installing
post-installation fixup
patching script interpreter paths in /nix/store/k9i0ana4jn3nd8sp50qjav42k4v4h7rr-bazel-0.13.0
checking for references to /tmp in /nix/store/k9i0ana4jn3nd8sp50qjav42k4v4h7rr-bazel-0.13.0...
/nix/store/k9i0ana4jn3nd8sp50qjav42k4v4h7rr-bazel-0.13.0
```
