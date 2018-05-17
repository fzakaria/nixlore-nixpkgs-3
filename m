From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Thu, 17 May 2018 19:43:28 +0000
Message-ID: <40575.c389986006@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-389986006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40575&attempt_id=f1b2ae93-b20b-4320-acb0-07796349a60c)

Attempted: cargo-update

Partial log (click to expand)
```
  14: std::rt::lang_start_internal
  15: main
  16: __libc_start_main
  17: _start
             at ../sysdeps/x86_64/start.S:120
builder for '/nix/store/b6bnc2mf0xd2b06kslhmcgjr6anpm4x9-rust_curl-sys-0.4.5.drv' failed with exit code 101
cannot build derivation '/nix/store/b676bm2zbpij293h06575riv754xxjcg-rust_libgit2-sys-0.6.19.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4ayyxh0w58vq1h8xacls1c8kxl0cbqqk-rust_git2-0.6.11.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zfki0xdgqxy66awfwyk9qb9qx16cp4bj-cargo-update-1.5.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/zfki0xdgqxy66awfwyk9qb9qx16cp4bj-cargo-update-1.5.2.drv' failed
```
