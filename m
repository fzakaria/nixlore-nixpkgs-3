From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 21:41:55 +0000
Message-ID: <47209.c423850097@nixpkgs.nixlore.dev>
In-Reply-To: <47209@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#issuecomment-423850097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47209&attempt_id=b68ee803-a15e-4a31-b964-49d5db90ae08)

Attempted: hdf4

Partial log (click to expand)
```
copying path '/nix/store/1ikjdn4r0kmz995cvwnks4sdywi9qp7i-libjpeg-turbo-1.5.3-bin' from 'https://cache.nixos.org'...
building '/nix/store/p85hvxclzhha43z7f21p2glvkh4sd3w9-64bit.drv'...
building '/nix/store/ikvi6vj3wzlx84cwb6fwsq082i3d3gi8-hdf-4.2.10-aarch64.patch.drv'...
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
building '/nix/store/03rk70xbr3v171l5gh8407m0w8zqqdpf-hdfi.h.drv'...
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
copying path '/nix/store/896hr8l72qhyhp57xz44856m5ab273w2-libjpeg-turbo-1.5.3-dev' from 'https://cache.nixos.org'...
error (ignored): unable to fork: Resource temporarily unavailable
error: unable to fork: Resource temporarily unavailable
```
