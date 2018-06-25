From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phonon-backend-vlc: use qt5 by default
Date: Mon, 25 Jun 2018 22:26:14 +0000
Message-ID: <42586.c400115546@nixpkgs.nixlore.dev>
In-Reply-To: <42586@nixpkgs.nixlore.dev>
References: <42586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42586#issuecomment-400115546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42586&attempt_id=db093956-1b04-4fe6-be41-f72c49f38edc)

Attempted: phonon-backend-vlc

Partial log (click to expand)
```
copying path '/nix/store/xm5qr2fydvkgjjs6zjryjjb56bc1rfcy-qtsvg-5.11.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/f3vz5l631i5d25370v2rcdimny86d4hf-qtx11extras-5.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6sc8isiky8jjf92xhimg1lxkazw6zhf4-qtsvg-5.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zax3vyi4d0ay7sn5gxr0f46blf073ccr-qtx11extras-5.11.0-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/r2x9vpbk9xkvsjhx1n02ggnm04215qv4-vlc-3.0.3.drv': 1 dependencies couldn't be built
copying path '/nix/store/jiqwxr6cgrjam0nbj7fwdqa6dyg8caxz-phonon-qt4-4.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/92b1k56fg7c04yp8n8vfgnz3j4irdiwk-qt-4.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a43rjn46qvbcf1my04d562nslnpfybm0-phonon-qt4-4.10.1-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/bq7nbhky0izpd8sdk52q14skkm05flaw-phonon-backend-vlc-qt4-0.10.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bq7nbhky0izpd8sdk52q14skkm05flaw-phonon-backend-vlc-qt4-0.10.1.drv' failed
```
