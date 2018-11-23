From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [staging-18.09] backport nss, libpng & sqlite updates
Date: Fri, 23 Nov 2018 19:28:57 +0000
Message-ID: <50963.c441307469@nixpkgs.nixlore.dev>
In-Reply-To: <50963@nixpkgs.nixlore.dev>
References: <50963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50963#issuecomment-441307469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50963&attempt_id=88c51f3d-0a01-48f5-a2a0-78a7967abe11)

Attempted: libpng, nss, sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/ng9rv5j2jllcy567mabjxclljjbmf6gy-apple-framework-NetFS.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vr3ilgd0fa7rz113n8hiy4yk062pf3bk-apple-framework-OpenDirectory.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0h7rfcl0cq7kj771bla0kigi1d56787a-apple-framework-CoreAudio.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lky8iw5j3m8p0zi5nndxid8x33rd8zk2-apple-framework-DiskArbitration.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b1vy8dvy7axj9mzdv4b28sdi8bj2r5x3-apple-framework-Security.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gnlzhr32a9qbil2y9gi32qk6p3ksivcm-apple-framework-ServiceManagement.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vhqva1kvhdi5ymyyq1jk850k5jn4a16z-apple-framework-CoreServices.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/i7hm9vak6ifwsjh6xdc30ad90k22qcri-nspr-4.19.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wnh9v7cjp5bx9j91z91my7rp83hb4x8i-nss-3.40.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wnh9v7cjp5bx9j91z91my7rp83hb4x8i-nss-3.40.drv' failed
```
