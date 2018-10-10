From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prooftree: cleaning
Date: Wed, 10 Oct 2018 18:14:31 +0000
Message-ID: <48168.c428675935@nixpkgs.nixlore.dev>
In-Reply-To: <48168@nixpkgs.nixlore.dev>
References: <48168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48168#issuecomment-428675935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48168&attempt_id=5440e053-6a44-45a1-95d4-2c17406cc347)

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
