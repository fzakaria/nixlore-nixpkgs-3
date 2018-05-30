From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: 0.9.8 -> 0.9.9
Date: Wed, 30 May 2018 23:15:49 +0000
Message-ID: <41267.c393349474@nixpkgs.nixlore.dev>
In-Reply-To: <41267@nixpkgs.nixlore.dev>
References: <41267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41267#issuecomment-393349474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41267&attempt_id=f7e6f85c-a2fc-4489-ad65-7a08274fc0a4)

Attempted: khal

Partial log (click to expand)
```
   Compiling backtrace v0.3.5
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/7yx1x18p9b8yng991pknrf46mz84qf44-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/d2wdy21mav0ws9irk2pflzjzjw4r4y8y-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qzixalzqmmqm33jczqslnd6c86nzm9p1-vdirsyncer-0.17.0a2-native.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/81bhfp8p7w6a6czmf8y63klcyajqgq2w-vdirsyncer-0.17.0a2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jqw0cdbmv8lwkacg6fy3dj2gjz306cl0-khal-0.9.9.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jqw0cdbmv8lwkacg6fy3dj2gjz306cl0-khal-0.9.9.drv' failed
```
