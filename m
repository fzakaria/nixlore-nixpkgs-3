From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.5 -> 1.47.6
Date: Fri, 09 Mar 2018 03:27:16 +0000
Message-ID: <36593.c371702283@nixpkgs.nixlore.dev>
In-Reply-To: <36593@nixpkgs.nixlore.dev>
References: <36593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36593#issuecomment-371702283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36593&attempt_id=874fc586-46b2-4209-878a-48fd285864b5)

Partial log (click to expand)
```
cannot build derivation '/nix/store/yhc53ba4h2sd6jy36krsjg7w7qjsk5iz-gettext-0.19.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fsxz8mibsx2c4sknx3jmyi0fa2i9r1gi-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0m48bdfawj0xb41k7zvyvwbjl2i2lmyg-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qbr0ajk384j0a9nhljxw4337mmw1aj3a-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7xncf2amlx9x8v3ccs6zfj64qmb5jhx3-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/155xdwzr2hb8x9qmdahvrkfja6sz47hm-perl-LocaleGettext-1.05.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ngnab9cka9i57kz973wq9xakbg5bi4a8-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/55sgpi1l5fyfy0x9zxj5f15myzg6g5h6-help2man-1.47.6.tar.xz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dncsjaarf3bmavyzxrixp5dak44psvw7-help2man-1.47.6.drv': 7 dependencies couldn't be built
error: build of '/nix/store/dncsjaarf3bmavyzxrixp5dak44psvw7-help2man-1.47.6.drv' failed
```
