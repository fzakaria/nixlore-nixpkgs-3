From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix bash completion, halve build time
Date: Wed, 25 Jul 2018 17:07:47 +0000
Message-ID: <44097.c407827127@nixpkgs.nixlore.dev>
In-Reply-To: <44097@nixpkgs.nixlore.dev>
References: <44097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44097#issuecomment-407827127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44097&attempt_id=3ae86382-7f05-4740-b812-2c06002b2beb)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 1.0s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 22 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/pag6bidzcpi2dfkn2kvks0c9blzijmc8-bazel-0.15.1
checking for references to /tmp/.bazel-1000 in /nix/store/pag6bidzcpi2dfkn2kvks0c9blzijmc8-bazel-0.15.1...
/nix/store/pag6bidzcpi2dfkn2kvks0c9blzijmc8-bazel-0.15.1
```
