From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel patch perl
Date: Tue, 21 Aug 2018 12:42:54 +0000
Message-ID: <45428.c414660320@nixpkgs.nixlore.dev>
In-Reply-To: <45428@nixpkgs.nixlore.dev>
References: <45428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45428#issuecomment-414660320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45428&attempt_id=d8895526-f967-4e26-9c01-c4ddfd48198b)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.7s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 22 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/14xqf8q9sgkxh9z1018c1lsfqyyhawax-bazel-0.15.2
checking for references to /tmp/.bazel-1000 in /nix/store/14xqf8q9sgkxh9z1018c1lsfqyyhawax-bazel-0.15.2...
/nix/store/14xqf8q9sgkxh9z1018c1lsfqyyhawax-bazel-0.15.2
```
