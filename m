From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, libiconv: Make setup hook work for cross
Date: Fri, 23 Mar 2018 17:53:55 +0000
Message-ID: <37707.c375749923@nixpkgs.nixlore.dev>
In-Reply-To: <37707@nixpkgs.nixlore.dev>
References: <37707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37707#issuecomment-375749923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37707&attempt_id=91b26eec-9c47-46a1-a5eb-6776596d0169)

Attempted: gettext, libiconv

Partial log (click to expand)
```
  /nix/store/v4rdagdy1dp425fkgf22dczyipririi0-stdenv-linux.drv
  /nix/store/b0c4kpl4m2m1ipr3bbpnw0iqzgykxar9-glibc-iconv-2.27.drv
  /nix/store/xxij5i8442pgk27pjf8s08iz2kw1nrfq-stdenv-linux.drv
  /nix/store/dldrd0havh0z29j3n1j771akr2nb40cg-gettext-0.19.8.drv
waiting for locks or build slots...
building '/nix/store/v4rdagdy1dp425fkgf22dczyipririi0-stdenv-linux.drv'...
building '/nix/store/b0c4kpl4m2m1ipr3bbpnw0iqzgykxar9-glibc-iconv-2.27.drv'...
'/nix/store/65bywak8rpbzmrdx0za6g86219x6szd7-glibc-iconv-2.27/include/iconv.h' -> '/nix/store/cvrbvx0jrcv7m4qim0332p2x9xzgkk30-glibc-2.27-dev/include/iconv.h'
/nix/store/6iwz2pqaaycznylbi38vk0yk2fhyvh3s-gettext-0.19.8
/nix/store/65bywak8rpbzmrdx0za6g86219x6szd7-glibc-iconv-2.27
```
