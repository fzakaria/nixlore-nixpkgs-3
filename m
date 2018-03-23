From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, libiconv: Make setup hook work for cross
Date: Fri, 23 Mar 2018 18:44:25 +0000
Message-ID: <37707.c375763742@nixpkgs.nixlore.dev>
In-Reply-To: <37707@nixpkgs.nixlore.dev>
References: <37707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37707#issuecomment-375763742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37707&attempt_id=e4c80c42-e129-4985-9930-3c00c92ce04a)

Attempted: gettext, libiconv

Partial log (click to expand)
```
cannot build derivation '/nix/store/j8ihdxvghbd8nyrbgrmnpb3ycizx0fcc-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/k0zd8xqdiyc67rmaz2krkdkvvz18c432-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3si0wbqic2qflpbwg7mwajgmvlv6048a-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ixz0ig00m3r7b4jljq4hmxrhbra7xpbq-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/hbg7l93dfvjyj2rgc6q9p84ks8fah3lp-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/mvzffxl97h5x10y8i49n5japbiylpkna-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/8531jnav21xjamn3rd6210k6sr4fyn1f-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/h7inv3dv6hjfpx3d09kgfzv0djzjn272-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/agw215vaqbqd9zkvadrf0zzsm53r1598-gettext-0.19.8.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/agw215vaqbqd9zkvadrf0zzsm53r1598-gettext-0.19.8.drv', '/nix/store/h7inv3dv6hjfpx3d09kgfzv0djzjn272-libiconv-osx-10.11.6.drv' failed
```
