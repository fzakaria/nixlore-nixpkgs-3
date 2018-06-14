From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.23.1 -> 3.24.0
Date: Thu, 14 Jun 2018 05:08:31 +0000
Message-ID: <41961.c397172126@nixpkgs.nixlore.dev>
In-Reply-To: <41961@nixpkgs.nixlore.dev>
References: <41961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41961#issuecomment-397172126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41961&attempt_id=7dc8c789-7bf0-4637-9d1c-fb62b72d0255)

Attempted: sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/xhxnxbwdgpmr4hgmxl1z3kffb5s5jsfa-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/lxxv4bj7879d69vpncbzws4459ifvg4a-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/clwqis1z47lrla0njgjxiv9m78wn6av3-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qwprskjdhzk3gyw215apmnzs0ys9l3kn-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/s780qdy3ackwny1ncrxz40fp2j081yyg-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0yfmdlpx797mkk2zydf90g1gp8j5a1i1-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/xprddb4w4k7l3rmqrp4j4zikw45260q3-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/fzp2ihhcn9x9nrlnwmbcm16a6jpmklrz-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/jv3dn3i10nx84vgh6yi0g8pfbn72wqy4-sqlite-3.24.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/jv3dn3i10nx84vgh6yi0g8pfbn72wqy4-sqlite-3.24.0.drv' failed
```
