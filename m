From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Thu, 23 Nov 2017 18:27:56 +0000
Message-ID: <31982.r78784734@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#pullrequestreview-78784734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
removed 'src/test/debuginfo/var-captured-in-sendable-closure.rs'
removed 'src/test/debuginfo/var-captured-in-stack-closure.rs'
configuring
configure flags: --prefix=/nix/store/sg80860pldx9g6d8awfdxidl17l9yq92-rustc-1.22.1 --release-channel=stable --enable-local-rust --local-rust-root=/nix/store/d5fxqy76rqscyaw9p1mnngkz86wq8pv2-rustc-bootstrap-1.21.0 --enable-rpath --enable-vendor --disable-locked-deps --default-linker=/nix/store/4z8vhlqrnfpjr963pgxhccyzhgpjflw7-clang-wrapper-4.0.1/bin/cc --default-ar=/nix/store/09jllpa592yk1yiz018yv6s5jjmzymf0-cctools-binutils-darwin/bin/ar --enable-clang
configure: processing command line
configure:
configure: error: Option '--enable-clang' is not recognized
builder for '/nix/store/6m5wrj6bhzy2kz6lb70fbq3wws8chj74-rustc-1.22.1.drv' failed with exit code 1
error: build of '/nix/store/6m5wrj6bhzy2kz6lb70fbq3wws8chj74-rustc-1.22.1.drv' failed on ‘mac1’
error: build of ‘/nix/store/6m5wrj6bhzy2kz6lb70fbq3wws8chj74-rustc-1.22.1.drv’ failed
```
