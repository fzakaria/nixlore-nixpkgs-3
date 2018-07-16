From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Mon, 16 Jul 2018 09:39:03 +0000
Message-ID: <42735.c405194977@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-405194977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42735&attempt_id=bf267bdb-c548-4003-b6c4-b9a0524c57c6)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 22 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/wfw5h52dm7yckh76hyw41jpqcrim4alh-bazel-0.15.0
checking for references to /tmp/.bazel-1000 in /nix/store/wfw5h52dm7yckh76hyw41jpqcrim4alh-bazel-0.15.0...
/nix/store/wfw5h52dm7yckh76hyw41jpqcrim4alh-bazel-0.15.0
```
