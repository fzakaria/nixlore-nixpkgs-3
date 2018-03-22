From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.10.1 -> 0.11.1
Date: Thu, 22 Mar 2018 14:52:37 +0000
Message-ID: <37624.c375334513@nixpkgs.nixlore.dev>
In-Reply-To: <37624@nixpkgs.nixlore.dev>
References: <37624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37624#issuecomment-375334513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37624&attempt_id=117f66cf-4b02-4bad-89c4-660d56641a0f)

Attempted: bazel

Partial log (click to expand)
```
PASSED in 0.1s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.4s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
installing
post-installation fixup
patching script interpreter paths in /nix/store/x5y0fs17z8xayw1lplp1hbl8ny6jxpqp-bazel-0.11.1
checking for references to /tmp in /nix/store/x5y0fs17z8xayw1lplp1hbl8ny6jxpqp-bazel-0.11.1...
/nix/store/x5y0fs17z8xayw1lplp1hbl8ny6jxpqp-bazel-0.11.1
```
