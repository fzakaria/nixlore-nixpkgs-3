From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable some imake builds on darwin
Date: Fri, 20 Apr 2018 06:38:09 +0000
Message-ID: <39173.c382995313@nixpkgs.nixlore.dev>
In-Reply-To: <39173@nixpkgs.nixlore.dev>
References: <39173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39173#issuecomment-382995313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39173&attempt_id=50ce6d35-8f35-4b42-9734-1e3578e235ba)

Attempted: xorg.xorgcffiles, xskat, oneko, Xaw3d, gv, xsok

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7gdrgsh111haj9aiavpca8n0r8h7vfsz-gv-3.7.4/bin
patching script interpreter paths in /nix/store/7gdrgsh111haj9aiavpca8n0r8h7vfsz-gv-3.7.4
/nix/store/7gdrgsh111haj9aiavpca8n0r8h7vfsz-gv-3.7.4/bin/gv-update-userconfig: interpreter directive changed from " /usr/bin/perl" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/7gdrgsh111haj9aiavpca8n0r8h7vfsz-gv-3.7.4...
/nix/store/djn1mp567yh5mih7mr8sczk1pnr0di4b-xorg-cf-files-1.0.6
/nix/store/hk64bsg1lxlfrd68133kljbmg8w5k4pc-xskat-4.0
/nix/store/q107w5yb39n3cpryh31jlcw0qhz9n4m9-oneko-1.2.5
/nix/store/lnyj8qd3xq796d6y76d47xvazz1vqh61-Xaw3d-1.6.2
/nix/store/7gdrgsh111haj9aiavpca8n0r8h7vfsz-gv-3.7.4
/nix/store/3v1z89x6rb9hh1bch3pmkrabi0b526nd-xsok-1.02
```
