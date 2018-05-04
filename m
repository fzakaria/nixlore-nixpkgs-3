From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minitube: 2.4 -> 2.9
Date: Fri, 04 May 2018 15:59:33 +0000
Message-ID: <39977.c386646439@nixpkgs.nixlore.dev>
In-Reply-To: <39977@nixpkgs.nixlore.dev>
References: <39977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39977#issuecomment-386646439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39977&attempt_id=59003af6-c9dc-4b1d-84d2-55a58fb9fd50)

Attempted: minitube

Partial log (click to expand)
```
copying path '/nix/store/qmy3scdwr360w7ndly8hvjv5523ngx3x-qttools-5.10.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/fb415hlj4pkx6l9i0wmbinslc0l6c4ji-phonon-qt5-4.9.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fcilava2s8xjwingfws0djjbxd71vxg9-qttools-5.10.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mip9360ljai70i4rm4wfiflrxkgmfja6-ffmpeg-2.8.13-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hxj676h7lf6mxivladwkl66l4qrirvyr-ffmpeg-2.8.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4x7js8w6caq50a9223j0n56dw1mf6isb-samba-4.7.6-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/w2gi5gf9v79pplwpgqjq6cpbv281mmlc-vlc-2.2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kymvbka65icgfzjp4mbv6k00z88maq62-phonon-backend-vlc-qt5-0.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bp32ni5l98hi8rqrnm1q217lyz33c6v3-minitube-2.9.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bp32ni5l98hi8rqrnm1q217lyz33c6v3-minitube-2.9.drv' failed
```
