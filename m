From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-2 -> 7.0.8-6
Date: Fri, 13 Jul 2018 10:05:16 +0000
Message-ID: <43469.c404788644@nixpkgs.nixlore.dev>
In-Reply-To: <43469@nixpkgs.nixlore.dev>
References: <43469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43469#issuecomment-404788644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43469&attempt_id=299c6370-58a3-4e4d-9ce7-1a054141051d)

Attempted: imagemagick7

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/24lvi2850i7shgy2gmmkv8lsv98fq8ik-imagemagick-7.0.8-6-dev
/nix/store/24lvi2850i7shgy2gmmkv8lsv98fq8ik-imagemagick-7.0.8-6-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/24lvi2850i7shgy2gmmkv8lsv98fq8ik-imagemagick-7.0.8-6-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/24lvi2850i7shgy2gmmkv8lsv98fq8ik-imagemagick-7.0.8-6-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/24lvi2850i7shgy2gmmkv8lsv98fq8ik-imagemagick-7.0.8-6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/p5xshf2449l6jv58kxj0zjsa9sdnjmk2-imagemagick-7.0.8-6-doc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p5xshf2449l6jv58kxj0zjsa9sdnjmk2-imagemagick-7.0.8-6-doc
checking for references to /build in /nix/store/p5xshf2449l6jv58kxj0zjsa9sdnjmk2-imagemagick-7.0.8-6-doc...
/nix/store/0cscwlv7smx49fyqgxl7zf10wgmvfr0k-imagemagick-7.0.8-6
```
