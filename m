From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.15.1 -> 0.15.2
Date: Wed, 25 Jul 2018 16:33:22 +0000
Message-ID: <44094.c407816955@nixpkgs.nixlore.dev>
In-Reply-To: <44094@nixpkgs.nixlore.dev>
References: <44094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44094#issuecomment-407816955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44094&attempt_id=910b2a8d-f259-4a17-a368-38cde5f43cd3)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 22 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/ibd6d3q391bsazhgvbka5dbhpd7zgi3n-bazel-0.15.2
checking for references to /tmp/.bazel-1000 in /nix/store/ibd6d3q391bsazhgvbka5dbhpd7zgi3n-bazel-0.15.2...
/nix/store/ibd6d3q391bsazhgvbka5dbhpd7zgi3n-bazel-0.15.2
```
