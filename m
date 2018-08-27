From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.15.2 -> 0.16.0
Date: Mon, 27 Aug 2018 10:43:56 +0000
Message-ID: <44677.c416187402@nixpkgs.nixlore.dev>
In-Reply-To: <44677@nixpkgs.nixlore.dev>
References: <44677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44677#issuecomment-416187402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44677&attempt_id=12a50973-face-4b5a-bb96-e75f0af3e907)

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
patching script interpreter paths in /nix/store/zb5hmpdx1hlpjlv7g33yia0f55bkv7pv-bazel-0.16.0
/nix/store/zb5hmpdx1hlpjlv7g33yia0f55bkv7pv-bazel-0.16.0
```
