From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Set a sensible strict action environment.
Date: Wed, 18 Jul 2018 17:47:35 +0000
Message-ID: <43530.c406017124@nixpkgs.nixlore.dev>
In-Reply-To: <43530@nixpkgs.nixlore.dev>
References: <43530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43530#issuecomment-406017124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43530&attempt_id=55b8afae-7b5b-4476-ac4a-767d5d24f5b5)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.8s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 22 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/0xpl3l0mwqshx5hccha77fq88irg6vay-bazel-0.15.1
checking for references to /tmp/.bazel-1000 in /nix/store/0xpl3l0mwqshx5hccha77fq88irg6vay-bazel-0.15.1...
/nix/store/0xpl3l0mwqshx5hccha77fq88irg6vay-bazel-0.15.1
```
