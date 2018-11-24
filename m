From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Sat, 24 Nov 2018 11:02:00 +0000
Message-ID: <50976.c441359642@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441359642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50976&attempt_id=4715677f-8a46-4348-b72d-81cab9d5f63f)

Attempted: slang

Partial log (click to expand)
```
cannot build derivation '/nix/store/q2xzzdrk5f3aamplvv81isrzh5k5930x-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ns60bj3pm5hy9z30882l0j5sw90yvp3v-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nyyjs5lbq9w2mgvvc29di4b780qzgp7a-cctools-binutils-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nx05yjf0hk158jxpvhfdq9jca8awjhlm-cctools-binutils-darwin-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/48d7s7x8qxyxyk6i36cy0xqf5a4jvxpg-clang-wrapper-5.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/l7wd296rqa1sj137x2nixmhxj2l00j6d-stdenv-darwin.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jmxff2mvgai4h5z7x1rnd4gnjrfbjcvy-libpng-apng-1.6.35.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vkki0aqnj5rn8z53bmjld8p225488zpl-readline-6.3p08.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9djzbwzykgx4ganv9n9w0i0ac49gcsw7-slang-2.3.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/9djzbwzykgx4ganv9n9w0i0ac49gcsw7-slang-2.3.2.drv' failed
```
