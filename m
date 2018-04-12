From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 12 Apr 2018 05:44:16 +0000
Message-ID: <38822.c380685355@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-380685355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38822&attempt_id=e5c046bb-1528-4aaa-9f64-6a607d412911)

Attempted: cvs

The following builds were skipped because they don't evaluate on x86_64-darwin: musl

Partial log (click to expand)
```
cannot build derivation '/nix/store/ir47f55f9jnnwzd2f6h7k5nmrcp63ks4-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mfsaf5172fbizwjbw547yyqjh40x8b26-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bxr22r68hqk154wxhhlq0cg60q9k42l2-texinfo-6.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bx3rgjkg5mpjbwpbac4jc8chfmls9cim-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pbvvgds3qn84bhfsy4vz9scswm414gvf-nano-2.9.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/v7qq9zqfqfdwzql6kfsjijr1gbkmz20z-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sqjrlm6x5vibd02f1zfiscpf47glh2wg-curl-7.59.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/4dfnjnarwd2p1lrbbh1x7fxxjiz4p4v1-vasnprintf-high-sierra-fix.diff.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/af40kw8xjd9bdai8nlp8dfhmdhb7j4fc-cvs-1.12.13.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/af40kw8xjd9bdai8nlp8dfhmdhb7j4fc-cvs-1.12.13.drv' failed
```
