From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Wed, 28 Mar 2018 19:12:04 +0000
Message-ID: <37608.c377002537@nixpkgs.nixlore.dev>
In-Reply-To: <37608@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#issuecomment-377002537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37608&attempt_id=51a7ad7b-ebae-4245-a38c-b811f047a0f6)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED
 in 0.4s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
installing
post-installation fixup
patching script interpreter paths in /nix/store/6rdvkgs8dk2ypyi962chgsj1mldppvjw-bazel-0.10.1
checking for references to /tmp in /nix/store/6rdvkgs8dk2ypyi962chgsj1mldppvjw-bazel-0.10.1...
/nix/store/6rdvkgs8dk2ypyi962chgsj1mldppvjw-bazel-0.10.1
```
