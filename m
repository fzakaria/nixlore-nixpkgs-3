From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.5 -> 1.47.6
Date: Fri, 09 Mar 2018 05:48:45 +0000
Message-ID: <36593.c371720197@nixpkgs.nixlore.dev>
In-Reply-To: <36593@nixpkgs.nixlore.dev>
References: <36593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36593#issuecomment-371720197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36593&attempt_id=afcf8383-c834-46bf-a1b1-4bcaf5fc794f)

Partial log (click to expand)
```
cannot build derivation '/nix/store/b64b2kqcw3lrii4cmf9zqygfvvghpy8y-gettext-0.19.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dfqfkq65nf04ssb7b85w9hlr85v4kj9n-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wj4i322bhkri2cj352bw4sw98mhq2bb4-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f33cllrbb2383d5pd7m1dh9nicv40iaa-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1yjiavm9hjrq0wp142j2f7bzc7if630d-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9anjc6mj325ysnihmg8k93vj4bdybac1-perl-LocaleGettext-1.05.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cybjpbqrzrb899b63bamr8k5f3i6qjih-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/28ly1kvsljri3535q1xhdj4flz5ngxrm-help2man-1.47.6.tar.xz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rklgvwz5bqg6kif9i1fpzz0fwdxfv9h9-help2man-1.47.6.drv': 7 dependencies couldn't be built
error: build of '/nix/store/rklgvwz5bqg6kif9i1fpzz0fwdxfv9h9-help2man-1.47.6.drv' failed
```
