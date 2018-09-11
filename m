From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.16.0 -> 0.16.1
Date: Tue, 11 Sep 2018 09:20:32 +0000
Message-ID: <46508.c420206704@nixpkgs.nixlore.dev>
In-Reply-To: <46508@nixpkgs.nixlore.dev>
References: <46508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46508#issuecomment-420206704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46508&attempt_id=a9575df8-90ce-403a-8c03-7dfff003b82d)

Attempted: bazel

Partial log (click to expand)
```
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.3s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 23 total actions
installing
post-installation fixup
patching script interpreter paths in /nix/store/yya7ssyi78gpnlqgq0hi421yygdzqqyz-bazel-0.16.1
checking for references to /tmp/.bazel-1000 in /nix/store/yya7ssyi78gpnlqgq0hi421yygdzqqyz-bazel-0.16.1...
/nix/store/yya7ssyi78gpnlqgq0hi421yygdzqqyz-bazel-0.16.1
```
