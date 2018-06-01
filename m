From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapmap: init at 0.6.1
Date: Fri, 01 Jun 2018 22:17:52 +0000
Message-ID: <41228.c394024155@nixpkgs.nixlore.dev>
In-Reply-To: <41228@nixpkgs.nixlore.dev>
References: <41228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41228#issuecomment-394024155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41228&attempt_id=8bb1adb0-9b60-4f78-8c2d-648b137ca86c)

Attempted: mapmap

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/7yx1x18p9b8yng991pknrf46mz84qf44-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/d2wdy21mav0ws9irk2pflzjzjw4r4y8y-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d7yxili5h426r90dk1lgsi4iakg39vlm-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ziahwa64qw7pccc24a6k3r40amj4sxwn-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1pcgkm0adalrrvbi96ydd88dncmf5rpx-gst-vaapi-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lhdk2hcfm5v7zxndigkzm0jkaq4a1xgh-mapmap-0.6.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lhdk2hcfm5v7zxndigkzm0jkaq4a1xgh-mapmap-0.6.1.drv' failed
```
