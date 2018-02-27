From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fix zathura on stable 17.09
Date: Tue, 27 Feb 2018 16:41:57 +0000
Message-ID: <35880.c368942665@nixpkgs.nixlore.dev>
In-Reply-To: <35880@nixpkgs.nixlore.dev>
References: <35880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35880#issuecomment-368942665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35880&attempt_id=c7407382-8c79-4ac9-95c0-f3434342dba7)

Partial log (click to expand)
```
installing desktop file
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gxj08i42xr431a9fcx21749ia22vf3bm-zathura-ps-0.2.3
shrinking /nix/store/gxj08i42xr431a9fcx21749ia22vf3bm-zathura-ps-0.2.3/lib/ps.so
stripping (with flags -S) in /nix/store/gxj08i42xr431a9fcx21749ia22vf3bm-zathura-ps-0.2.3/lib 
patching script interpreter paths in /nix/store/gxj08i42xr431a9fcx21749ia22vf3bm-zathura-ps-0.2.3
checking for references to /tmp/nix-build-zathura-ps-0.2.3.drv-0 in /nix/store/gxj08i42xr431a9fcx21749ia22vf3bm-zathura-ps-0.2.3...
building path(s) ‘/nix/store/cfgqczr8rkpapmg803r32qb5vd1k0vrp-zathura-with-plugins-0.3.8’
/nix/store/cfgqczr8rkpapmg803r32qb5vd1k0vrp-zathura-with-plugins-0.3.8
```
