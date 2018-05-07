From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.8.0 -> 2.9.0
Date: Mon, 07 May 2018 07:25:09 +0000
Message-ID: <40076.c386981484@nixpkgs.nixlore.dev>
In-Reply-To: <40076@nixpkgs.nixlore.dev>
References: <40076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40076#issuecomment-386981484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40076&attempt_id=6993a07e-a13c-4a95-aac1-f103de95d3d3)

Attempted: mbedtls

Partial log (click to expand)
```
source root is source
patching sources
applying patch /nix/store/pbip32vbqclwbcnmr71w22md0wlhj264-darwin_dylib.patch
patching file library/Makefile
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file library/Makefile.rej
builder for '/nix/store/12gar1z0sli0rdkpxdpy9d32i4x6kfp6-mbedtls-2.9.0.drv' failed with exit code 1
error: build of '/nix/store/12gar1z0sli0rdkpxdpy9d32i4x6kfp6-mbedtls-2.9.0.drv' failed
```
