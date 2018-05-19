From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Sat, 19 May 2018 22:20:15 +0000
Message-ID: <40575.c390436421@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-390436421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40575&attempt_id=0bede448-c670-432d-ab94-25d78165fb7c)

Attempted: cargo-update

Partial log (click to expand)
```
  14: std::rt::lang_start_internal
  15: main
  16: __libc_start_main
  17: <unknown>
             at ../sysdeps/aarch64/start.S:92
builder for '/nix/store/vpj0dlxwxsjlfjwi4hm0sls0amv2cbnz-rust_curl-sys-0.4.5.drv' failed with exit code 101
cannot build derivation '/nix/store/k6r37s27a56b1kng621kpszdj1fia6z4-rust_libgit2-sys-0.6.19.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h5b2zbppygab2bk80a7yki63b03wha86-rust_git2-0.6.11.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/33msvccx3jc5ky1z2bnympns5bd4a3fd-cargo-update-1.5.2.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/33msvccx3jc5ky1z2bnympns5bd4a3fd-cargo-update-1.5.2.drv' failed
```
