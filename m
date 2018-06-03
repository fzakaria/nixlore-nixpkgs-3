From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-import: fix environment bugs
Date: Sun, 03 Jun 2018 12:39:56 +0000
Message-ID: <41371.c394159641@nixpkgs.nixlore.dev>
In-Reply-To: <41371@nixpkgs.nixlore.dev>
References: <41371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41371#issuecomment-394159641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41371&attempt_id=c6495484-ef9d-4dd3-85bf-841653bb7936)

Attempted: passExtensions.pass-import

Partial log (click to expand)
```
copying path '/nix/store/8djk909yzc0lngahdan5yl652qa06bl3-python3.6-defusedxml-0.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dsr1mw33zcx300i4j4z1s7zh24qy7scg-python3-3.6.5-env' from 'https://cache.nixos.org'...
copying path '/nix/store/6sjyc9j6pqlqpjbh0djlbxp834qmjzaz-texinfo-6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/8i2chclkaz1360v59h66lhy8z4h2v7cb-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/9sh21njz4kmk50jr4gi9sqqprfvh6r9s-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/bhqkrs98x77apk777620yn10q7i1vmsp-pinentry-1.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gj8v8d9dlk6pm25w39hzysrbbc3c5nih-gnupg-2.2.7.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/xikrrz347hp812ph183d3dxvv2agjwhp-password-store-1.7.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g7bx1ii0f8x2819cp79djzn1y8pilzs8-pass-import-2.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/g7bx1ii0f8x2819cp79djzn1y8pilzs8-pass-import-2.2.drv' failed
```
