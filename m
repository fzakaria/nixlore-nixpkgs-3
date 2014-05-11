From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: update to 0.10 release
Date: Sun, 11 May 2014 22:41:58 +0000
Message-ID: <2398.c42785805@nixpkgs.nixlore.dev>
In-Reply-To: <2398@nixpkgs.nixlore.dev>
References: <2398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2398#issuecomment-42785805
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that didn't work:

```
make[1]: Leaving directory `/private/var/folders/ll/jzfpr6bj6px5ln438v15ngk80000gn/T/nix-build-rust-0.10.drv-0/rust-0.10/src/compiler-rt'
building x86_64-apple-darwin/rt/libbacktrace.a
touch x86_64-apple-darwin/rt/libbacktrace.a
building x86_64-apple-darwin/stage0/bin/rustc
fetch: x86_64-apple-darwin/stage0/bin/rustc
cp: cannot stat '/nix/store/dpcfcxl6ayh70sryb9331dq7iqn8c1jr-rust-stage0/lib/rustlib/x86_64-apple-darwin/lib/*': No such file or directory
cp: cannot stat '/nix/store/dpcfcxl6ayh70sryb9331dq7iqn8c1jr-rust-stage0/lib/libextra*.dylib': No such file or directory
cp: cannot stat '/nix/store/dpcfcxl6ayh70sryb9331dq7iqn8c1jr-rust-stage0/lib/librust*.dylib': No such file or directory
cp: cannot stat '/nix/store/dpcfcxl6ayh70sryb9331dq7iqn8c1jr-rust-stage0/lib/libstd*.dylib': No such file or directory
cp: cannot stat '/nix/store/dpcfcxl6ayh70sryb9331dq7iqn8c1jr-rust-stage0/lib/libsyntax*.dylib': No such file or directory
make: *** [x86_64-apple-darwin/stage0/bin/rustc] Error 1
builder for `/nix/store/v1a80hzyf1aiy0gx53kw34ff2kxc0hww-rust-0.10.drv' failed with exit code 2
error: build of `/nix/store/v1a80hzyf1aiy0gx53kw34ff2kxc0hww-rust-0.10.drv' failed
```

I'll have to give it a little more thought...
