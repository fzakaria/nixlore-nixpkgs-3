From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.1.1 -> 0.2.0
Date: Mon, 19 Mar 2018 22:17:59 +0000
Message-ID: <37352.c374402037@nixpkgs.nixlore.dev>
In-Reply-To: <37352@nixpkgs.nixlore.dev>
References: <37352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37352#issuecomment-374402037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37352&attempt_id=e9394574-2a91-45e4-89cb-2a84182e860c)

Attempted: zig

Partial log (click to expand)
```
cannot build derivation '/nix/store/dw2y8ynfpq49jp52m50gcdanz3ds8pw2-linux-pam-1.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5dabvdg707lsk0hchrpgb1c2zq5kcizy-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/bakhpk7q027n5974q5h1yq9cwr6h410q-util-linux-2.31.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/3mi4n3g81apmwmxlzngp2qi3kzlps8pq-e2fsprogs-1.44.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/a0fyvvp6gqcsjb54ys84ynb5q4p7dn93-libarchive-3.3.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/jssmy6248qghb0sk3r8b4xgwjhayrknr-cmake-3.10.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/7adynjdq95md0xph03r8iclpbfwbbnrr-llvm-6.0.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/k1sgnmpybv9xir0g59a2g7jgpxnjic6k-clang-6.0.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/04lpv9kgbbb7s0kaw0a5j37rml87p06q-zig-0.2.0.drv': 6 dependencies couldn't be built
error: build of '/nix/store/04lpv9kgbbb7s0kaw0a5j37rml87p06q-zig-0.2.0.drv' failed
```
