From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 12:34:55 +0000
Message-ID: <47442.c425421411@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425421411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=181cbf75-8b6a-4250-a35c-2fcfde1ecb9d)

Attempted: gmic-qt

Partial log (click to expand)
```
copying path '/nix/store/4rq4db7pawrvlnarsf7m6h27mysf7rm3-kxmlgui-5.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/npmirnf2j67aqfa056ng8q963fcy1bb3-ktextwidgets-5.50.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/vpc7c9rh6g7d80nhpaqd25s28gghhalc-kwallet-5.50.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/fzv6d014xdj8yn7sf29h9yihizi2c9yh-kxmlgui-5.50.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5r7y5ic7z7s6z05q9fhpr5dmvh8wy66y-kbookmarks-5.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ldchfa852jzi5wckfmif0z1i11lpdixy-kio-5.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yz2wmsni941q4r726dr40x9qz0r4hlr0-kio-5.50.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ni6p6rx7qdkwh6j6bkgq91vfds04gj07-krita-4.1.1' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/x9w1rz3nmnbga9kr8aw7xq714l90gc4v-gmic-qt-2.3.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x9w1rz3nmnbga9kr8aw7xq714l90gc4v-gmic-qt-2.3.6.drv' failed
```
