From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: 4.1.1p1 -> 4.1.1p2
Date: Sat, 21 Jul 2018 04:58:12 +0000
Message-ID: <43853.c406770858@nixpkgs.nixlore.dev>
In-Reply-To: <43853@nixpkgs.nixlore.dev>
References: <43853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43853#issuecomment-406770858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43853&attempt_id=cf1cdc6c-0d56-486b-8c56-81845dc983aa)

Attempted: pkgsi686Linux.singular

Partial log (click to expand)
```
copying path '/nix/store/wgjvikj5y8600n0s4ig3bw326wzklp34-curl-7.60.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/cq1j6j4p0hiblcm65m6b5r38fzj7irr7-gnugrep-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vb833mk26ani944lq22aypkkyd7r9d4i-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/s1qqva75n8xhmzi0f1i6b813xxz3ahv1-autoconf-2.69' from 'https://cache.nixos.org'...
copying path '/nix/store/zw4znrg59m27w811fb7srvgz50n3inq7-automake-1.16.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fxc1zjprywzcisggmwpd25nw8r2r9l5l-help2man-1.47.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nxz9sxh7l3ksr2mqz519af6lhsp2ai5p-openssl-1.0.2o-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/66x72nd4cr6iik9qh5icmblkh1gzgm33-openssl-1.0.2o-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/njd200xbyl3v6sjg04qrx9ml38y4y4sk-curl-7.60.0-dev' from 'https://cache.nixos.org'...
error: a 'i686-linux' is required to build '/nix/store/zri11v108yx0s6hca3p1sv66vjc0a4ld-singular-4.1.1p2.tar.gz.drv', but I am a 'aarch64-linux'
```
