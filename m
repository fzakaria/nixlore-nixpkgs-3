From: "bbarkerro" <bbarkerro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustc will not be able to discover gfortran libraries
Date: Sun, 17 Jun 2018 21:14:37 +0000
Message-ID: <31874.c397907041@nixpkgs.nixlore.dev>
In-Reply-To: <31874@nixpkgs.nixlore.dev>
References: <31874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31874#issuecomment-397907041
X-GitHub-Login: bbarkerro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just wondering if I should file a new issue. Trying to build a large software package with many deps, and am getting the issue:

```
checking whether the Accelerate framework for lapack is available... no
checking whether package blas is provided... no
checking whether package lapack is provided... yes
checking for library containing dgetrf_... no
configure: error: lapack function dgetrf_ not found with -L/nix/store/m8bgjcy0fhc1l02kpz2s7a
yj6gd5p017-liblapack-3.8.0/lib -llapack      
```
