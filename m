From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.11.0 -> 1.11.3
Date: Tue, 07 Aug 2018 01:19:53 +0000
Message-ID: <44509.c410901751@nixpkgs.nixlore.dev>
In-Reply-To: <44509@nixpkgs.nixlore.dev>
References: <44509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44509#issuecomment-410901751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44509&attempt_id=598ab175-168d-4c3f-a974-420adbc51e32)

Attempted: libinput

Partial log (click to expand)
```
building of '/nix/store/hs1hgb5f7pm7sbhc7xprn2xdd26qngjs-llvm-6.0.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/x6d6ybidxl4rdkvb48g6kggwdpsvkqh7-mesa-noglu-18.1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6bhl2h10k77pc84qlmca8p7gbb8rck0f-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/00yhcj52z5kdzznangl8mjmcz708scp6-cairo-1.15.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gwaj15rv2df25n6awghhj9g09l726vx4-absolute_gir_path.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wp3fdlf6ig29x869x6imb2qmlgdxql5f-gobject-introspection-1.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hgn68g9aljafxjcpw2k5sk977dx9y7vc-libgudev-232.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b6713rkljcrk57xqz126lfca7gnx4b6c-libwacom-0.29.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k9cj60f94g97mdzc92bfmaf0il9qn9jk-libinput-1.11.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k9cj60f94g97mdzc92bfmaf0il9qn9jk-libinput-1.11.3.drv' failed
```
