From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.16.1 -> 0.17.1
Date: Sun, 16 Sep 2018 08:48:13 +0000
Message-ID: <46700.c421725734@nixpkgs.nixlore.dev>
In-Reply-To: <46700@nixpkgs.nixlore.dev>
References: <46700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46700#issuecomment-421725734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46700&attempt_id=0b193d3e-1fd3-467c-b2ab-24de35d02df4)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 21 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/pgx85qfcdkyh8836xcw1wg5hq7nz8v8g-bazel-0.17.1
checking for references to /tmp/.bazel-1000 in /nix/store/pgx85qfcdkyh8836xcw1wg5hq7nz8v8g-bazel-0.17.1...
/nix/store/pgx85qfcdkyh8836xcw1wg5hq7nz8v8g-bazel-0.17.1
```
