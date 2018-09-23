From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 21:53:59 +0000
Message-ID: <47209.c423850817@nixpkgs.nixlore.dev>
In-Reply-To: <47209@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#issuecomment-423850817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47209&attempt_id=37e601f6-467e-4961-87e4-64998f91c30a)

Attempted: hdf4

Partial log (click to expand)
```
  /nix/store/03rk70xbr3v171l5gh8407m0w8zqqdpf-hdfi.h.drv
  /nix/store/b2kza6br518afsx39sqn1gz4r5f6aq3j-reproducible-builds.patch.drv
  /nix/store/ikvi6vj3wzlx84cwb6fwsq082i3d3gi8-hdf-4.2.10-aarch64.patch.drv
  /nix/store/p85hvxclzhha43z7f21p2glvkh4sd3w9-64bit.drv
  /nix/store/599ra6d97kmx5p05lkglr8c14w2y53r1-hdf-4.2.14.drv
building '/nix/store/p85hvxclzhha43z7f21p2glvkh4sd3w9-64bit.drv'...
building '/nix/store/ikvi6vj3wzlx84cwb6fwsq082i3d3gi8-hdf-4.2.10-aarch64.patch.drv'...
building '/nix/store/03rk70xbr3v171l5gh8407m0w8zqqdpf-hdfi.h.drv'...
error (ignored): unable to fork: Resource temporarily unavailable
error: unable to fork: Resource temporarily unavailable
```
