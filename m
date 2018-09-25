From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc*: fix libgomp (OpenMP) to work w/musl, don't build DSO using initial-exec
Date: Tue, 25 Sep 2018 05:35:15 +0000
Message-ID: <47309.c424212952@nixpkgs.nixlore.dev>
In-Reply-To: <47309@nixpkgs.nixlore.dev>
References: <47309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47309#issuecomment-424212952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47309&attempt_id=f3ddea7e-f53e-4b71-b630-3b983c7f8c1b)

Attempted: gcc, gcc7, openblas

Partial log (click to expand)
```
  /nix/store/6jalg1y82lmircxvg159q616fl2qsqdm-gcc-7.3.0
  /nix/store/lg3s38557262fsifkzbxyf1vp883nj15-openblas-0.3.1
  /nix/store/qidjv1minlnixkgxp61919id2hb71s4b-gcc-wrapper-7.3.0
copying path '/nix/store/lg3s38557262fsifkzbxyf1vp883nj15-openblas-0.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/50hnnx8f3zn7v7r6c5p37872j2bijhzw-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/6jalg1y82lmircxvg159q616fl2qsqdm-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qidjv1minlnixkgxp61919id2hb71s4b-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/qidjv1minlnixkgxp61919id2hb71s4b-gcc-wrapper-7.3.0
/nix/store/qidjv1minlnixkgxp61919id2hb71s4b-gcc-wrapper-7.3.0
/nix/store/lg3s38557262fsifkzbxyf1vp883nj15-openblas-0.3.1
```
