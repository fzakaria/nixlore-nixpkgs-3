From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-35 -> 7.0.8-2
Date: Sun, 24 Jun 2018 05:32:29 +0000
Message-ID: <42494.c399730875@nixpkgs.nixlore.dev>
In-Reply-To: <42494@nixpkgs.nixlore.dev>
References: <42494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42494#issuecomment-399730875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42494&attempt_id=0516f283-ef3c-4272-9825-d9005a0c5944)

Attempted: imagemagick7

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/r3fxl2w0q3fznl4gyvn56pdhbxq9gs5z-imagemagick-7.0.8-2-dev
/nix/store/r3fxl2w0q3fznl4gyvn56pdhbxq9gs5z-imagemagick-7.0.8-2-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/r3fxl2w0q3fznl4gyvn56pdhbxq9gs5z-imagemagick-7.0.8-2-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/r3fxl2w0q3fznl4gyvn56pdhbxq9gs5z-imagemagick-7.0.8-2-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/r3fxl2w0q3fznl4gyvn56pdhbxq9gs5z-imagemagick-7.0.8-2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/m01m8n49415li30wryl5ylrsm729ldp2-imagemagick-7.0.8-2-doc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m01m8n49415li30wryl5ylrsm729ldp2-imagemagick-7.0.8-2-doc
checking for references to /build in /nix/store/m01m8n49415li30wryl5ylrsm729ldp2-imagemagick-7.0.8-2-doc...
/nix/store/jmr5qy1mwx5bckmgyrygk6c97cdzkxxj-imagemagick-7.0.8-2
```
