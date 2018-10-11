From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prooftree: cleaning
Date: Thu, 11 Oct 2018 06:15:11 +0000
Message-ID: <48168.c428833582@nixpkgs.nixlore.dev>
In-Reply-To: <48168@nixpkgs.nixlore.dev>
References: <48168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48168#issuecomment-428833582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48168&attempt_id=13eb07bb-99d9-47f8-a336-eae21b5be63c)

Attempted: prooftree

Partial log (click to expand)
```
cp prooftree.1 /nix/store/yzdxx3glxs204305m9dbv9d128jdxz27-prooftree-0.13/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yzdxx3glxs204305m9dbv9d128jdxz27-prooftree-0.13
shrinking /nix/store/yzdxx3glxs204305m9dbv9d128jdxz27-prooftree-0.13/bin/prooftree
gzipping man pages under /nix/store/yzdxx3glxs204305m9dbv9d128jdxz27-prooftree-0.13/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzdxx3glxs204305m9dbv9d128jdxz27-prooftree-0.13/bin
patching script interpreter paths in /nix/store/yzdxx3glxs204305m9dbv9d128jdxz27-prooftree-0.13
checking for references to /build in /nix/store/yzdxx3glxs204305m9dbv9d128jdxz27-prooftree-0.13...
/nix/store/yzdxx3glxs204305m9dbv9d128jdxz27-prooftree-0.13
```
