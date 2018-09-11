From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.16.0 -> 0.16.1
Date: Tue, 11 Sep 2018 05:07:23 +0000
Message-ID: <46508.c420148341@nixpkgs.nixlore.dev>
In-Reply-To: <46508@nixpkgs.nixlore.dev>
References: <46508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46508#issuecomment-420148341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46508&attempt_id=8e3414e5-5eb5-4a46-88e8-2c6e37a04976)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.7s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 23 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/yya7ssyi78gpnlqgq0hi421yygdzqqyz-bazel-0.16.1
checking for references to /tmp/.bazel-1000 in /nix/store/yya7ssyi78gpnlqgq0hi421yygdzqqyz-bazel-0.16.1...
/nix/store/yya7ssyi78gpnlqgq0hi421yygdzqqyz-bazel-0.16.1
```
