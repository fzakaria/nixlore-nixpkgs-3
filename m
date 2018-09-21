From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: Build everywhere, since MinGW works, for 18.09
Date: Fri, 21 Sep 2018 18:44:34 +0000
Message-ID: <47144.c423635135@nixpkgs.nixlore.dev>
In-Reply-To: <47144@nixpkgs.nixlore.dev>
References: <47144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47144#issuecomment-423635135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47144&attempt_id=6a183f38-897a-4398-b372-f7e2fc68b981)

Attempted: libusb1

Partial log (click to expand)
```
  /nix/store/szngijpsf3hcnyn87fg4xrx2zvn0xk2q-libgpg-error-1.28
  /nix/store/vw1y121r5mqv1a3ccnx8hv7gh4vxc0p5-libgcrypt-1.8.3
copying path '/nix/store/2glwg8aamgz98gzj7cx0m54la078hvcb-libcap-2.25-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/3yap906kk4v4p79v406zdi5mli1slj0g-lz4-1.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/8iy0xs1s4s4g3s5hgc7vj1f47djpmzpa-util-linux-2.32.1' from 'https://cache.nixos.org'...
copying path '/nix/store/szngijpsf3hcnyn87fg4xrx2zvn0xk2q-libgpg-error-1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/vw1y121r5mqv1a3ccnx8hv7gh4vxc0p5-libgcrypt-1.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/c2n0xkdgy2sff955jirbr2zcshd99rhs-systemd-239-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/2a627gccggykbypmnl3kmwqwgz8d9b8p-libusb-1.0.22' from 'https://cache.nixos.org'...
/nix/store/2a627gccggykbypmnl3kmwqwgz8d9b8p-libusb-1.0.22
```
