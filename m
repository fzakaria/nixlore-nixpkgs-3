From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-{5,6}: unconditionally set triples
Date: Sun, 24 Jun 2018 00:14:45 +0000
Message-ID: <42454.c399719089@nixpkgs.nixlore.dev>
In-Reply-To: <42454@nixpkgs.nixlore.dev>
References: <42454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42454#issuecomment-399719089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42454&attempt_id=1a16449b-4088-4ab4-a4b3-a4bcd784dd9d)

Attempted: tests.cc-wrapper-clang-5, tests.cc-wrapper-libcxx-5

Partial log (click to expand)
```
[ 83%] Built target clangTidyReadabilityModule
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/14g487rcf8x4wkgj1will5rzgwh8y6ln-clang-5.0.2.drv' failed with exit code 2
cannot build derivation '/nix/store/15wq0pqj581xy45ng0l2xqhmx2bzqx96-clang-wrapper-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f5kl5682rln4j3pns50894gvklklxc67-clang-wrapper-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8wsq7abgdz9qb3y0zhbzxd8hvybbd04y-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wn0a5s5c7qsmfl00nk1vg5bchvdf2fbg-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jlihins57dnf87nc2f8h0rmwz6j6b1i8-cc-wrapper-test.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/km9m9kdwmk5q1fgkq9gbgw5cs99971sd-cc-wrapper-test.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jlihins57dnf87nc2f8h0rmwz6j6b1i8-cc-wrapper-test.drv', '/nix/store/km9m9kdwmk5q1fgkq9gbgw5cs99971sd-cc-wrapper-test.drv' failed
```
