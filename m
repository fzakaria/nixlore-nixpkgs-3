From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Mon, 09 Apr 2018 13:10:32 +0000
Message-ID: <38642.c379746164@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-379746164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38642&attempt_id=deb57f80-8a85-4a13-8936-80183888116f)

Attempted: guake

Partial log (click to expand)
```
test [compile-fail] compile-fail-fulldeps/proc-macro/illegal-proc-macro-derive-use.rs ... ok
test [compile-fail] compile-fail-fulldeps/proc-macro/derive-still-gated.rs ... ok
test [compile-fail] compile-fail-fulldeps/plugin-as-extern-crate.rs ... ok
test [compile-fail] compile-fail-fulldeps/macro-crate-unexported-macro.rs ... ok
building of '/nix/store/36rq4v2m89p1r1i8vv4lh9ay89pangil-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/hrbjq2kvdyzpf96q608wiqfcf0hw7vdc-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/23kb52lidbayzi0wiksqzh8a5kfysrhw-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3j20ci1wq4czdjdfng8zp2xfw513khz6-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/98rk5qy7ffrhi2gymy4spvahzdzn50jv-guake-3.0.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/98rk5qy7ffrhi2gymy4spvahzdzn50jv-guake-3.0.5.drv' failed
```
