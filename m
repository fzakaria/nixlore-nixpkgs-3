From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 07:05:57 +0000
Message-ID: <42631.c400565667@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400565667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=290367c5-bb57-4aa8-afba-46c0f1de029e)

Attempted: firefox

The following builds were skipped because they don't evaluate on aarch64-linux: firefox-bin

Partial log (click to expand)
```
make[3]: *** [/build/firefox-61.0/config/rules.mk:950: force-cargo-library-build] Error 101
make[3]: Leaving directory '/build/firefox-61.0/obj-aarch64-unknown-linux-gnu/toolkit/library/rust'
make[2]: *** [/build/firefox-61.0/config/recurse.mk:73: toolkit/library/rust/target] Error 2
make[2]: Leaving directory '/build/firefox-61.0/obj-aarch64-unknown-linux-gnu'
make[1]: *** [/build/firefox-61.0/config/recurse.mk:33: compile] Error 2
make[1]: Leaving directory '/build/firefox-61.0/obj-aarch64-unknown-linux-gnu'
make: *** [/build/firefox-61.0/config/rules.mk:418: default] Error 2
builder for '/nix/store/6lz8l8h32qal3i8p540x7f2lxw6rz70d-firefox-unwrapped-61.0.drv' failed with exit code 2
cannot build derivation '/nix/store/0qdxrw6jb3hadvy0m5lljh9fbzm5lavq-firefox-61.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0qdxrw6jb3hadvy0m5lljh9fbzm5lavq-firefox-61.0.drv' failed
```
