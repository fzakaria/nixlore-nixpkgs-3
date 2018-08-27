From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.15.2 -> 0.16.0
Date: Mon, 27 Aug 2018 11:03:01 +0000
Message-ID: <44677.c416191431@nixpkgs.nixlore.dev>
In-Reply-To: <44677@nixpkgs.nixlore.dev>
References: <44677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44677#issuecomment-416191431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44677&attempt_id=238d3152-0153-4d15-a4f9-f12992eba635)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.8s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 22 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/f9w3vavmpq4f9gjrdxjcp13cdj84w6sb-bazel-0.16.0
checking for references to /tmp/.bazel-1000 in /nix/store/f9w3vavmpq4f9gjrdxjcp13cdj84w6sb-bazel-0.16.0...
/nix/store/f9w3vavmpq4f9gjrdxjcp13cdj84w6sb-bazel-0.16.0
```
