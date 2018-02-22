From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: init at 0.1.2
Date: Thu, 22 Feb 2018 11:20:57 +0000
Message-ID: <35329.c367650860@nixpkgs.nixlore.dev>
In-Reply-To: <35329@nixpkgs.nixlore.dev>
References: <35329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35329#issuecomment-367650860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35329&attempt_id=edddad70-baa4-48c9-9fa8-105d4a22a66f)

Partial log (click to expand)
```
Running cargo build --release
error: the listed checksum of `/build/rustc-1.24.0-src/src/vendor/curl-sys/curl/config.sub` has changed:
expected: 72e02ea93447038f8ced24f296b31e0f397bbcc6b32abdcf9b38c80f153433fd
actual:   676dc7792e9516c88bf730794b12a3f8d27f73ff639f39a7fe8b45a3e86d58e3

directory sources are not intended to be edited, if modifications are required then it is recommended that [replace] is used with a forked copy of the source
builder for '/nix/store/kr65mv7xnzb7bk45ws65pa741qkkd1s5-cargo-0.24.0.drv' failed with exit code 101
cannot build derivation '/nix/store/g1hvzx8yx5kfssdmc5bwbzrw5vk80619-sit-0.1.2-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vnvh7jf7jxd1h0ddxpj15z0jbvx18x0c-sit-0.1.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vnvh7jf7jxd1h0ddxpj15z0jbvx18x0c-sit-0.1.2.drv' failed
```
