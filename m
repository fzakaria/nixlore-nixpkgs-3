From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Sun, 21 Oct 2018 11:56:45 +0000
Message-ID: <48715.c431662821@nixpkgs.nixlore.dev>
In-Reply-To: <48715@nixpkgs.nixlore.dev>
References: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715#issuecomment-431662821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48715&attempt_id=33b3b04d-8268-4fc0-8aba-6bba1706f5a6)

Attempted: firefoxPackages.firefox

Partial log (click to expand)
```
To learn more, run the command again with --verbose.
make[3]: *** [/build/firefox-62.0.3/config/rules.mk:951: force-cargo-library-build] Error 101
make[3]: Leaving directory '/build/firefox-62.0.3/obj-aarch64-unknown-linux-gnu/toolkit/library/rust'
make[2]: *** [/build/firefox-62.0.3/config/recurse.mk:74: toolkit/library/rust/target] Error 2
make[2]: Leaving directory '/build/firefox-62.0.3/obj-aarch64-unknown-linux-gnu'
make[1]: *** [/build/firefox-62.0.3/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-62.0.3/obj-aarch64-unknown-linux-gnu'
make: *** [/build/firefox-62.0.3/config/rules.mk:418: default] Error 2
builder for '/nix/store/jmlnvcvx872xys5ciw3habizr32ip8gy-firefox-unwrapped-62.0.3.drv' failed with exit code 2
error: build of '/nix/store/jmlnvcvx872xys5ciw3habizr32ip8gy-firefox-unwrapped-62.0.3.drv' failed
```
