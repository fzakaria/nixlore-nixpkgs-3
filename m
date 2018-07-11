From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.3.3.7 -> 0.3.3.8
Date: Wed, 11 Jul 2018 04:47:17 +0000
Message-ID: <43319.c404043844@nixpkgs.nixlore.dev>
In-Reply-To: <43319@nixpkgs.nixlore.dev>
References: <43319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43319#issuecomment-404043844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43319&attempt_id=b70336fb-3c21-4d7a-b137-cf8546d59c0c)

Attempted: tor

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2bdp7jf7x8snpkgnfyq7mivkf1b2chln-tor-0.3.3.8/bin
patching script interpreter paths in /nix/store/2bdp7jf7x8snpkgnfyq7mivkf1b2chln-tor-0.3.3.8
/nix/store/2bdp7jf7x8snpkgnfyq7mivkf1b2chln-tor-0.3.3.8/bin/torify: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2bdp7jf7x8snpkgnfyq7mivkf1b2chln-tor-0.3.3.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/9vwm2y35f0niyr2l0dx5zp723i2gxj82-tor-0.3.3.8-geoip
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9vwm2y35f0niyr2l0dx5zp723i2gxj82-tor-0.3.3.8-geoip
checking for references to /build in /nix/store/9vwm2y35f0niyr2l0dx5zp723i2gxj82-tor-0.3.3.8-geoip...
/nix/store/2bdp7jf7x8snpkgnfyq7mivkf1b2chln-tor-0.3.3.8
```
