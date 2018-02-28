From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 16.1 -> 17
Date: Wed, 28 Feb 2018 11:34:40 +0000
Message-ID: <35694.c369212410@nixpkgs.nixlore.dev>
In-Reply-To: <35694@nixpkgs.nixlore.dev>
References: <35694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35694#issuecomment-369212410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35694&attempt_id=366749d2-ae6d-4305-9514-ac44fc887ea1)

Partial log (click to expand)
```
shrinking /nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0/lib/libmpi_mpifh.so.40.0.0
shrinking /nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0/lib/libmpi_usempif08.so.40.0.0
shrinking /nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0/lib/libompitrace.so.40.0.0
shrinking /nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0/lib/liboshmem.so.40.0.0
gzipping man pages under /nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0/lib  /nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0/bin 
patching script interpreter paths in /nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0
checking for references to /tmp/nix-build-openmpi-3.0.0.drv-0 in /nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0...
/nix/store/ri8wah3v6db39m4fp5rs8zz7rrj0q62z-openmpi-3.0.0
```
