From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phonon-backend-vlc: use qt5 by default
Date: Tue, 26 Jun 2018 15:56:07 +0000
Message-ID: <42586.c400364000@nixpkgs.nixlore.dev>
In-Reply-To: <42586@nixpkgs.nixlore.dev>
References: <42586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42586#issuecomment-400364000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42586&attempt_id=64d223ef-c8a6-4eb1-a627-97f1644e0b16)

Attempted: phonon-backend-vlc

The following builds were skipped because they don't evaluate on aarch64-linux: tomahawk

Partial log (click to expand)
```
builder for '/nix/store/fhs150gvirinppx9h31y9cb5md92b1vz-live555-2018.02.28.drv' failed with exit code 2
cannot build derivation '/nix/store/r2x9vpbk9xkvsjhx1n02ggnm04215qv4-vlc-3.0.3.drv': 1 dependencies couldn't be built
copying path '/nix/store/yw1rgbjzya6ib5j0rajz12g4vs1dhlxb-libmng-2.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ymqllblhmk5lzqbi09n45va7by1k4np8-gst-plugins-base-0.10.36-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y97hwkj6ir0kgbfynj37sjwbbk7vk93x-qt-4.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/jiqwxr6cgrjam0nbj7fwdqa6dyg8caxz-phonon-qt4-4.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/92b1k56fg7c04yp8n8vfgnz3j4irdiwk-qt-4.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a43rjn46qvbcf1my04d562nslnpfybm0-phonon-qt4-4.10.1-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/bq7nbhky0izpd8sdk52q14skkm05flaw-phonon-backend-vlc-qt4-0.10.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bq7nbhky0izpd8sdk52q14skkm05flaw-phonon-backend-vlc-qt4-0.10.1.drv' failed
```
