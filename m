From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.312 -> 0.313
Date: Sun, 08 Jul 2018 11:16:53 +0000
Message-ID: <43195.c403280466@nixpkgs.nixlore.dev>
In-Reply-To: <43195@nixpkgs.nixlore.dev>
References: <43195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43195#issuecomment-403280466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43195&attempt_id=bb4ff72f-2d59-437f-af34-a7ea667aad38)

Attempted: hwdata

Partial log (click to expand)
```
copying path '/nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/vk023jbb8b933aj2gy2vh4a1qjicsa82-zlib-1.2.11-dev' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
acquiring/releasing lock: Resource deadlock avoided
copying path '/nix/store/mgmvqq74j9d7pc657n08pxvjlmx7nmav-xz-5.2.4-bin' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
cannot build derivation '/nix/store/smxdfn336v9yz06j4xph32ms4n9ldn90-v0.313.tar.gz.drv': 3 dependencies couldn't be built
copying path '/nix/store/rc89d76g3dbfaa1jrnzlini9j2ny88xv-glibc-2.27-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/5ilpnjaw8x3rw1scl7nnds7hcw7fczcq-hwdata-0.313.drv': 3 dependencies couldn't be built
error: build of '/nix/store/5ilpnjaw8x3rw1scl7nnds7hcw7fczcq-hwdata-0.313.drv' failed
```
