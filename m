From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: use tmpfiles.d to wipe QML cache
Date: Mon, 09 Jul 2018 08:50:35 +0000
Message-ID: <43243.c403407277@nixpkgs.nixlore.dev>
In-Reply-To: <43243@nixpkgs.nixlore.dev>
References: <43243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43243#issuecomment-403407277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43243&attempt_id=a688e1f8-bb4c-43ad-9fb4-79fcc9d1e78d)

Attempted: sddm

Partial log (click to expand)
```
copying path '/nix/store/04yw8k4vqz2nhgivq41p48ypcml6z0qp-libinput-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5cz2w25zja5p61y531avkm02wzigd864-qtbase-5.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/51a693by1pgp3hmwg5jqdvlcdrxihw34-qtbase-5.11.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/p0a4y355q1aflsk0ck96hhq2zfcy6p21-qtdeclarative-5.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c061k2v33ls33p5d0jjm3y59ps8kklk3-qtsvg-5.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nxdcyvsxqrgvdvpcmyjd2jqgply4ipkg-qtsvg-5.11.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/3mby8k8p0w9dq5523asgg05nhx1ny9xz-qtxmlpatterns-5.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/37k30wq5m9k74q7s5drvzjgxkcvps1rm-qtdeclarative-5.11.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/dc4spl5nlxsj0wny5v581gxqsiw6fawj-sddm-0.17.0' from 'https://cache.nixos.org'...
/nix/store/dc4spl5nlxsj0wny5v581gxqsiw6fawj-sddm-0.17.0
```
