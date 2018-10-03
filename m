From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.1.1 -> 4.1.3
Date: Wed, 03 Oct 2018 16:42:47 +0000
Message-ID: <47776.c426709264@nixpkgs.nixlore.dev>
In-Reply-To: <47776@nixpkgs.nixlore.dev>
References: <47776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47776#issuecomment-426709264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47776&attempt_id=40b93f38-da07-4f99-ad06-840981a97d7b)

Attempted: krita

Partial log (click to expand)
```
copying path '/nix/store/k70wczrzdykng1c60j9rfimsbvh6jb2h-kwallet-5.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qj6v9ggxxfhfybvhz5as13i5ilx7jfa9-kxmlgui-5.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9gw18k8a81ziznwl1km4632xx61ydya1-kbookmarks-5.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f4dp91q7bp9v5z03ka7nrkrx055d73s1-kio-5.50.0-dev' from 'https://cache.nixos.org'...
 13  232M   13 31.3M    0     0  5743k      0  0:00:41  0:00:05  0:00:36 7070k
curl: (56) Recv failure: Connection reset by peer
error: cannot download krita-4.1.3.tar.gz from any mirror
builder for '/nix/store/8nj558k0rx8md5f37sgwada0lw6fb5s6-krita-4.1.3.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/4p4nww4am3rg4gkkbrkwwdjl3bsm4631-krita-4.1.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4p4nww4am3rg4gkkbrkwwdjl3bsm4631-krita-4.1.3.drv' failed
```
