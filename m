From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: 4.2.13 -> 4.2.14
Date: Sun, 08 Jul 2018 11:16:47 +0000
Message-ID: <43198.c403280459@nixpkgs.nixlore.dev>
In-Reply-To: <43198@nixpkgs.nixlore.dev>
References: <43198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43198#issuecomment-403280459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43198&attempt_id=ac49549a-b861-4f44-980e-b2c6b5a9cca4)

Attempted: hdf4

Partial log (click to expand)
```
copying path '/nix/store/6p1fhq3in72grwr4v2q7fnrh6l2f67k8-libjpeg-turbo-1.5.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mgmvqq74j9d7pc657n08pxvjlmx7nmav-xz-5.2.4-bin' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
acquiring/releasing lock: Resource deadlock avoided
copying path '/nix/store/8s3841sn2r12bslssrx49fxjz3qwpbhg-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/rc89d76g3dbfaa1jrnzlini9j2ny88xv-glibc-2.27-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/aj0ksm7r752hj4j69kz0y2cal6w0mi9h-libjpeg-turbo-1.5.3-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/bcxwvp2zmyzxd2i0qxqhr3x7qymsnygi-hdf-4.2.14.tar.bz2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jxczr1rbkhsj4ld3bas3mh131di1f6ps-hdf-4.2.14.drv': 4 dependencies couldn't be built
error: build of '/nix/store/jxczr1rbkhsj4ld3bas3mh131di1f6ps-hdf-4.2.14.drv' failed
```
