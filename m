From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Fri, 30 Nov 2018 01:00:10 +0000
Message-ID: <48803.c443051567@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-443051567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=11492b27-b4cd-48ff-8f85-9a1eb20639bd)

Attempted: c-ares, ncurses, openssl, perl, proot, stdenv, zlib

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/z9c3dcwn2jkvqddz33yj5kxyydcighsw-proot-5.1.0/bin
patching script interpreter paths in /nix/store/z9c3dcwn2jkvqddz33yj5kxyydcighsw-proot-5.1.0
checking for references to /build in /nix/store/z9c3dcwn2jkvqddz33yj5kxyydcighsw-proot-5.1.0...
/nix/store/d18x3g8zgfrklv7icklspf05h4m8714x-c-ares-1.15.0
/nix/store/cz2gp7aicnwkmid3ixab0kyyb7sas8dd-ncurses-6.1
/nix/store/43yr9rihhfccpqzgj65l82mxkf9aad53-openssl-1.0.2p-bin
/nix/store/nv50smxc219sc49cwgvp0fi9w172y1b4-perl-5.28.0
/nix/store/z9c3dcwn2jkvqddz33yj5kxyydcighsw-proot-5.1.0
/nix/store/vxg1lrr6vpxqhvg402z099wvkb3qbby2-stdenv-linux
/nix/store/0s979pchvsfaz0svsb9cyzyxyckhl8ij-zlib-1.2.11
```
