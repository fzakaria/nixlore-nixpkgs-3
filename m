From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoice2data: init at 0.2.93
Date: Wed, 30 May 2018 16:08:44 +0000
Message-ID: <41256.c393220301@nixpkgs.nixlore.dev>
In-Reply-To: <41256@nixpkgs.nixlore.dev>
References: <41256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41256#issuecomment-393220301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41256&attempt_id=40d6d0e8-1191-4a52-b3b8-228c68dd6831)

Attempted: invoice2data

Partial log (click to expand)
```
   Compiling flate2 v1.0.1
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
building of '/nix/store/7yx1x18p9b8yng991pknrf46mz84qf44-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/d2wdy21mav0ws9irk2pflzjzjw4r4y8y-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d7yxili5h426r90dk1lgsi4iakg39vlm-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yfx0pcq7m5a92n1c421060w9hmqxwhv9-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/badvhn0clfcq7v2qmk5ngdfvsf0lbs4c-python3.6-invoice2data-0.2.93.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/badvhn0clfcq7v2qmk5ngdfvsf0lbs4c-python3.6-invoice2data-0.2.93.drv' failed
```
