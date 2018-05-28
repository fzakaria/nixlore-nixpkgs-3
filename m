From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Mon, 28 May 2018 17:14:23 +0000
Message-ID: <40925.c392572825@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-392572825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40925&attempt_id=34141466-c354-4729-a52c-25faa997476d)

Attempted: invoice2data

Partial log (click to expand)
```
cannot build derivation '/nix/store/kgl62bgbp9ywi7fmvmzbmw8k0v2mpqmk-gtk-doc-1.28.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/49010dvv9nca686sdiswwqnw84by537v-gdk-pixbuf-2.36.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zbpqz70m5hk4k5yv5spyxhb6qvyp7d0i-gtk+3-3.22.29.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/1bp1aw18biqixdn1m4h923ai2959ppk3-libgsf-1.14.42.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hs4ykgrrnkbdixyli7q9z5m5j7yxy7xa-librsvg-2.42.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/54ifvawyn4n5wd9kj0fq34pwlk05lff2-qtbase-5.10.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8h96dcwhngdr9jb9fx0nd41qqqiswi7q-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dy08s0mpw2wn8fzshcy6fjnksajhqrcf-xpdf-4.00.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s6xygr3mk5d6s8jwpjmpsr5nr9bmclr3-python2.7-invoice2data-0.2.93.drv': 3 dependencies couldn't be built
error: build of '/nix/store/s6xygr3mk5d6s8jwpjmpsr5nr9bmclr3-python2.7-invoice2data-0.2.93.drv' failed
```
