From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.5.0 -> 1.7.0
Date: Sat, 06 Jan 2018 21:00:58 +0000
Message-ID: <33532.r87084451@nixpkgs.nixlore.dev>
In-Reply-To: <33532@nixpkgs.nixlore.dev>
References: <33532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33532#pullrequestreview-87084451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
builder for ‘/nix/store/dp475g1wbgbgxa7l3nvpbinwpqs7jx8i-ldc-1.7.0-src.tar.gz.drv’ failed with exit code 254
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
builder for ‘/nix/store/2ynb7g7gxc3qi89zvsg9z833z5jdb9k5-ldcBuild-0.17.5.drv’ failed with exit code 254
cannot build derivation ‘/nix/store/x82ggmhbra43cjyc3bc8kn8mgw2005w4-ldcUnittests-0.17.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/msk5h94yhda2h5khdxdwqvmgd5h87m99-ldc-0.17.5.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/5bsj3kz05vnk8ckcjnr3kwza9m8nz201-ldcBuild-1.7.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/yya6vjxh5w9hn2g0hdg6qbpfkk4amsn8-ldcUnittests-1.7.0.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/5c0jzbwaxdybxlhz7k2l4qjsl406w0f4-ldc-1.7.0.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/5c0jzbwaxdybxlhz7k2l4qjsl406w0f4-ldc-1.7.0.drv’ failed
```
