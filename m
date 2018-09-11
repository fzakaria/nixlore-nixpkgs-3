From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.16.0 -> 0.16.1
Date: Tue, 11 Sep 2018 09:21:16 +0000
Message-ID: <46508.c420206916@nixpkgs.nixlore.dev>
In-Reply-To: <46508@nixpkgs.nixlore.dev>
References: <46508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46508#issuecomment-420206916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46508&attempt_id=e82d1347-1bbf-4c45-9669-26bcf884d3f3)

Attempted: bazel

Partial log (click to expand)
```
//examples/cpp:hello-success_test                                        PASSED in 0.1s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 21 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/qdhndfj41pb9lzrvkrzy75iz7qi3n4f9-bazel-0.16.1
/nix/store/qdhndfj41pb9lzrvkrzy75iz7qi3n4f9-bazel-0.16.1
```
