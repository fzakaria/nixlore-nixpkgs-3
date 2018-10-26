From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser: 8.0.2 -> 8.0.3
Date: Fri, 26 Oct 2018 18:51:02 +0000
Message-ID: <49173.c433508446@nixpkgs.nixlore.dev>
In-Reply-To: <49173@nixpkgs.nixlore.dev>
References: <49173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49173#issuecomment-433508446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49173&attempt_id=d6b70d9f-f80a-4f0f-9a7b-78b399b95dfd)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
   Compiling gkrust-shared v0.1.0 (/build/tor-browser/toolkit/library/rust/shared)
   Compiling gkrust v0.1.0 (/build/tor-browser/toolkit/library/rust)
    Finished release [optimized] target(s) in 23m 55s
make[3]: Leaving directory '/build/tor-browser/obj-aarch64-unknown-linux-gnu/toolkit/library/rust'
make[2]: Leaving directory '/build/tor-browser/obj-aarch64-unknown-linux-gnu'
make[1]: *** [/build/tor-browser/config/recurse.mk:33: compile] Error 2
make[1]: Leaving directory '/build/tor-browser/obj-aarch64-unknown-linux-gnu'
make: *** [/build/tor-browser/config/rules.mk:434: default] Error 2
builder for '/nix/store/9zdzsippbj540l1ngkbax945v21h5sdy-tor-browser-unwrapped-8.0.3.drv' failed with exit code 2
error: build of '/nix/store/9zdzsippbj540l1ngkbax945v21h5sdy-tor-browser-unwrapped-8.0.3.drv' failed
```
