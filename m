From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Sat, 10 Nov 2018 15:02:23 +0000
Message-ID: <48519.c437589851@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-437589851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48519&attempt_id=c92e663f-64a9-471d-b106-65c3e3783b6f)

Attempted: fwupd, libxmlb

Partial log (click to expand)
```

meson.build:1:0: ERROR:  Meson version is 0.46.1 but project requires >=0.47.0.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/pbqjgm0rqczsz41lxlf6c3xaczqg4m8h-libxmlb-0.1.4.drv' failed with exit code 1
copying path '/nix/store/3wzy2k9ib6dfy78axhfqhc61qzgbvd7h-glib-networking-2.56.0' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/006fjpp880j2s334fgl00vq64w5bblkj-libproxy-0.4.15-dev' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/nicvm41jdz2mrfdmif7dznh2mmvk4a3y-glib-networking-2.56.0-dev' from 'https://nix-cache.s3.amazonaws.com'...
cannot build derivation '/nix/store/f690zqmk60v92bgz42alz6z46rgbj40x-fwupd-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f690zqmk60v92bgz42alz6z46rgbj40x-fwupd-1.2.0.drv', '/nix/store/pbqjgm0rqczsz41lxlf6c3xaczqg4m8h-libxmlb-0.1.4.drv' failed
```
