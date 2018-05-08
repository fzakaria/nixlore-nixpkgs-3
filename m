From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.11.1 -> 0.12.0
Date: Tue, 08 May 2018 12:39:41 +0000
Message-ID: <39585.c387388503@nixpkgs.nixlore.dev>
In-Reply-To: <39585@nixpkgs.nixlore.dev>
References: <39585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39585#issuecomment-387388503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39585&attempt_id=0bb6b1d9-ef54-444a-95fe-3caf8bf93aa7)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.1s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.5s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
installing
post-installation fixup
patching script interpreter paths in /nix/store/z6pn7zf1qjrzi5zfbjklws4bz8nhzl1y-bazel-0.12.0
checking for references to /tmp in /nix/store/z6pn7zf1qjrzi5zfbjklws4bz8nhzl1y-bazel-0.12.0...
/nix/store/z6pn7zf1qjrzi5zfbjklws4bz8nhzl1y-bazel-0.12.0
```
