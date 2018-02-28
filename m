From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sec: 2.7.7 -> 2.7.12
Date: Wed, 28 Feb 2018 17:28:50 +0000
Message-ID: <36016.c369316013@nixpkgs.nixlore.dev>
In-Reply-To: <36016@nixpkgs.nixlore.dev>
References: <36016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36016#issuecomment-369316013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36016&attempt_id=6f90f5f1-65dd-4deb-8629-bff5cea8c7b9)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zcwsxvjzxw1k3933dmm0y030ywbza147-sec-2.7.12
gzipping man pages under /nix/store/zcwsxvjzxw1k3933dmm0y030ywbza147-sec-2.7.12/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zcwsxvjzxw1k3933dmm0y030ywbza147-sec-2.7.12/bin
patching script interpreter paths in /nix/store/zcwsxvjzxw1k3933dmm0y030ywbza147-sec-2.7.12
/nix/store/zcwsxvjzxw1k3933dmm0y030ywbza147-sec-2.7.12/bin/sec: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/zcwsxvjzxw1k3933dmm0y030ywbza147-sec-2.7.12...
/nix/store/zcwsxvjzxw1k3933dmm0y030ywbza147-sec-2.7.12
```
