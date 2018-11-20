From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.cvxopt: 1.2.1 -> 1.2.2
Date: Tue, 20 Nov 2018 12:36:20 +0000
Message-ID: <49994.c440258457@nixpkgs.nixlore.dev>
In-Reply-To: <49994@nixpkgs.nixlore.dev>
References: <49994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49994#issuecomment-440258457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49994&attempt_id=e42aaded-ac56-4c9f-8d8c-2743750d9638)

Attempted: suitesparse

Partial log (click to expand)
```
these paths will be fetched (14.28 MiB download, 68.82 MiB unpacked):
  /nix/store/1mr5kl3nx74plgwyp99lmjr08x13m1zw-gfortran-7.3.0-lib
  /nix/store/j0fbs9gz178cknpzrpvngald2ca5msvy-suitesparse-5.3.0
  /nix/store/k7q2kh3mhfsd53wiy0fyxcm02klq2i0k-openblas-0.3.3
  /nix/store/wcg2bimzqhqza2vz86hbf2q904pkfy85-glibc-2.27
copying path '/nix/store/wcg2bimzqhqza2vz86hbf2q904pkfy85-glibc-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/1mr5kl3nx74plgwyp99lmjr08x13m1zw-gfortran-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/k7q2kh3mhfsd53wiy0fyxcm02klq2i0k-openblas-0.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/j0fbs9gz178cknpzrpvngald2ca5msvy-suitesparse-5.3.0' from 'https://cache.nixos.org'...
/nix/store/j0fbs9gz178cknpzrpvngald2ca5msvy-suitesparse-5.3.0
```
