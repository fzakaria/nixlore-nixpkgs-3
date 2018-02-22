From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: init at 0.1.2
Date: Thu, 22 Feb 2018 11:28:51 +0000
Message-ID: <35329.c367652544@nixpkgs.nixlore.dev>
In-Reply-To: <35329@nixpkgs.nixlore.dev>
References: <35329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35329#issuecomment-367652544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35329&attempt_id=8e8af68c-b8da-4bf7-be41-dc6dcefb9370)

Partial log (click to expand)
```
Running cargo build --release
error: the listed checksum of `/build/rustc-1.24.0-src/src/vendor/curl-sys/curl/config.guess` has changed:
expected: fbc2337aa59a204f5d74743b82c8be7aab8b39853b4e54a888008f70430c4305
actual:   b06e352e721d59f95f9e8701390b56e1eb49cc6e6db2f8a5f9e41f4852f449fa

directory sources are not intended to be edited, if modifications are required then it is recommended that [replace] is used with a forked copy of the source
builder for '/nix/store/kr65mv7xnzb7bk45ws65pa741qkkd1s5-cargo-0.24.0.drv' failed with exit code 101
cannot build derivation '/nix/store/g1hvzx8yx5kfssdmc5bwbzrw5vk80619-sit-0.1.2-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vnvh7jf7jxd1h0ddxpj15z0jbvx18x0c-sit-0.1.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vnvh7jf7jxd1h0ddxpj15z0jbvx18x0c-sit-0.1.2.drv' failed
```
