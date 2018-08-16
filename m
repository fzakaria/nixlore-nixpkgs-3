From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix hydron service, update hydron and meguca
Date: Thu, 16 Aug 2018 06:51:11 +0000
Message-ID: <45098.c413444146@nixpkgs.nixlore.dev>
In-Reply-To: <45098@nixpkgs.nixlore.dev>
References: <45098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45098#issuecomment-413444146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45098&attempt_id=2587b1a1-5268-43a5-9c82-d441f63bbdfa)

Attempted: meguca

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hv32ia16csmhv1q36gp2hgzwb6z63kxx-meguca-unstable-2018-08-13-bin
shrinking /nix/store/hv32ia16csmhv1q36gp2hgzwb6z63kxx-meguca-unstable-2018-08-13-bin/bin/meguca
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hv32ia16csmhv1q36gp2hgzwb6z63kxx-meguca-unstable-2018-08-13-bin/bin
patching script interpreter paths in /nix/store/hv32ia16csmhv1q36gp2hgzwb6z63kxx-meguca-unstable-2018-08-13-bin
checking for references to /build in /nix/store/hv32ia16csmhv1q36gp2hgzwb6z63kxx-meguca-unstable-2018-08-13-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/hv32ia16csmhv1q36gp2hgzwb6z63kxx-meguca-unstable-2018-08-13-bin
```
