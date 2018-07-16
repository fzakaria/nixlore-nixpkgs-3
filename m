From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Mon, 16 Jul 2018 19:26:29 +0000
Message-ID: <42735.c405353860@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-405353860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42735&attempt_id=97d88b07-c848-417c-879f-3e57eef785e4)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.2s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 22 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/zzvg2cql1pi00ickrdcidyg1bpf206r7-bazel-0.15.1
checking for references to /tmp/.bazel-1000 in /nix/store/zzvg2cql1pi00ickrdcidyg1bpf206r7-bazel-0.15.1...
/nix/store/zzvg2cql1pi00ickrdcidyg1bpf206r7-bazel-0.15.1
```
