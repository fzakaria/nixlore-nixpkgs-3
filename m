From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.17.1 -> 0.18.0
Date: Tue, 16 Oct 2018 10:14:24 +0000
Message-ID: <48492.c430182259@nixpkgs.nixlore.dev>
In-Reply-To: <48492@nixpkgs.nixlore.dev>
References: <48492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48492#issuecomment-430182259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48492&attempt_id=fff10926-de17-4ad0-843b-95276b96f26c)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.4s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 21 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/nfmcvjngqsikj6pj5rr4qdd7vc7rpf2n-bazel-0.18.0
checking for references to /tmp/.bazel-1000 in /nix/store/nfmcvjngqsikj6pj5rr4qdd7vc7rpf2n-bazel-0.18.0...
/nix/store/nfmcvjngqsikj6pj5rr4qdd7vc7rpf2n-bazel-0.18.0
```
