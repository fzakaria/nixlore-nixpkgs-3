From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Tue, 27 Feb 2018 12:03:00 +0000
Message-ID: <35763.c368851945@nixpkgs.nixlore.dev>
In-Reply-To: <35763@nixpkgs.nixlore.dev>
References: <35763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35763#issuecomment-368851945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35763&attempt_id=9760195e-8d32-433c-8a74-c7dbcc734ab8)

Partial log (click to expand)
```
cannot build derivation '/nix/store/8xd3gxx6zg65q1clabyplmsslgllsv4x-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lr1g1s4k47nwy76qa98w8v8d5gxbvgac-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mkgplhhvfhxpqlgiavyxfray556bcjj0-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/irjqknxbjlcjqly0mql8gix5z4yfxsnr-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/sncgjpfmlz4b4y727j4xilwsy31hkcj6-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6wvqn3l9kyrlj43g1qzv1qqr63wlwpgp-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/w5gw1gvd2a2xhvixl6dhccds8bgfp7iv-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/9ly1qqdia3gylpcp0k75n21xwsrywgch-libedit-20170329-3.1.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4kzkqk87yq1xz39dn3pmgsw26d5amfnd-libedit-20170329-3.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/4kzkqk87yq1xz39dn3pmgsw26d5amfnd-libedit-20170329-3.1.drv' failed
```
