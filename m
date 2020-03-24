From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-clhpp: 2.0.10 -> 2.0.11
Date: Tue, 24 Mar 2020 18:28:10 +0000
Message-ID: <82837.r380587303@nixpkgs.nixlore.dev>
In-Reply-To: <82837@nixpkgs.nixlore.dev>
References: <82837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82837#pullrequestreview-380587303
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on master

```
error: build of '/nix/store/63z88icqmg7x576sjqc3f8i01iy019wb-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/82837
7 package failed to build:
arrayfire ethash ethminer forge luxcorerender mandelbulber opencl-info

3 package built:
clfft khronos-ocl-icd-loader opencl-clhpp
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
