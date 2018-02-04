From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 17.10 -> 17.50
Date: Sun, 04 Feb 2018 21:49:07 +0000
Message-ID: <34594.c362942818@nixpkgs.nixlore.dev>
In-Reply-To: <34594@nixpkgs.nixlore.dev>
References: <34594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34594#issuecomment-362942818
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build.
```
[...]
patching sources
/nix/store/78sxg2kvl2klplqfx22s6b42lds7qq23-stdenv/setup: line 1222: pushd: usr/src/amdgpu-pro-17.50-511655: No such file or directory
```

I'd expect that for drivers the main part is testing whether they work with some devices, not building itself.
