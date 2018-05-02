From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-27 -> 7.0.7-29
Date: Wed, 02 May 2018 21:58:18 +0000
Message-ID: <39888.c386134539@nixpkgs.nixlore.dev>
In-Reply-To: <39888@nixpkgs.nixlore.dev>
References: <39888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39888#issuecomment-386134539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39888&attempt_id=4eb75922-80b0-47db-8be4-498e451e7f21)

Attempted: imagemagick7

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/r2by0frfjygzv8rkbz42v5cg72k72dni-imagemagick-7.0.7-29-dev
/nix/store/r2by0frfjygzv8rkbz42v5cg72k72dni-imagemagick-7.0.7-29-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/r2by0frfjygzv8rkbz42v5cg72k72dni-imagemagick-7.0.7-29-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/r2by0frfjygzv8rkbz42v5cg72k72dni-imagemagick-7.0.7-29-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/r2by0frfjygzv8rkbz42v5cg72k72dni-imagemagick-7.0.7-29-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1gj56dmx4flvx6hb29ck4aywxah7dxka-imagemagick-7.0.7-29-doc
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1gj56dmx4flvx6hb29ck4aywxah7dxka-imagemagick-7.0.7-29-doc
checking for references to /build in /nix/store/1gj56dmx4flvx6hb29ck4aywxah7dxka-imagemagick-7.0.7-29-doc...
/nix/store/chfm5pf3h6gk62vb410z0r683prf36q2-imagemagick-7.0.7-29
```
