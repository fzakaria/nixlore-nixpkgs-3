From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper: skip known-broken sanitizer cases
Date: Mon, 04 Jun 2018 00:40:53 +0000
Message-ID: <41284.c394206258@nixpkgs.nixlore.dev>
In-Reply-To: <41284@nixpkgs.nixlore.dev>
References: <41284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41284#issuecomment-394206258
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith Do you know what's going on with this latest error:

https://hydra.nixos.org/build/75406498/nixlog/1

```
ld: file not found: /nix/store/wdiibxx7221iiv8cdgdafgbmkvb58bw9-clang-wrapper-6.0.0/resource-root/lib/darwin/libclang_rt.asan_osx_dynamic.dylib
clang-6.0: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/ih843k6q8xv3xbakp7r370377z18wnci-cc-wrapper-test.drv' failed with exit code 1
```
