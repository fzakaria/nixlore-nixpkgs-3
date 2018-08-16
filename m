From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: patch runfiles.bash to include defaultShellPath in PATH
Date: Thu, 16 Aug 2018 21:12:21 +0000
Message-ID: <44079.c413686378@nixpkgs.nixlore.dev>
In-Reply-To: <44079@nixpkgs.nixlore.dev>
References: <44079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44079#issuecomment-413686378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44079&attempt_id=7474bc42-0207-4fb9-922c-3e190ddf349e)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.6s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 22 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/lnj8yjlhvapswyvxc47ibbjdakapx1yk-bazel-0.15.2
checking for references to /tmp/.bazel-1000 in /nix/store/lnj8yjlhvapswyvxc47ibbjdakapx1yk-bazel-0.15.2...
/nix/store/lnj8yjlhvapswyvxc47ibbjdakapx1yk-bazel-0.15.2
```
