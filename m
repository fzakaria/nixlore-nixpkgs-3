From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] parity: 1.9.5 -> 1.9.7; parity-beta: 1.10.0 -> 1.10.2
Date: Fri, 27 Apr 2018 12:44:21 +0000
Message-ID: <39111.c384959220@nixpkgs.nixlore.dev>
In-Reply-To: <39111@nixpkgs.nixlore.dev>
References: <39111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39111#issuecomment-384959220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39111&attempt_id=6756d340-3aec-4bb3-a8ed-b00def0bc7d5)

Attempted: parity, parity-beta

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mj8jh17vcb3hy4rayyv3kwdg34499ff4-parity-1.9.7
shrinking /nix/store/mj8jh17vcb3hy4rayyv3kwdg34499ff4-parity-1.9.7/bin/parity
shrinking /nix/store/mj8jh17vcb3hy4rayyv3kwdg34499ff4-parity-1.9.7/bin/librlp_derive.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mj8jh17vcb3hy4rayyv3kwdg34499ff4-parity-1.9.7/bin
patching script interpreter paths in /nix/store/mj8jh17vcb3hy4rayyv3kwdg34499ff4-parity-1.9.7
checking for references to /build in /nix/store/mj8jh17vcb3hy4rayyv3kwdg34499ff4-parity-1.9.7...
/nix/store/mj8jh17vcb3hy4rayyv3kwdg34499ff4-parity-1.9.7
/nix/store/3zsi4p69g44nv6q2lx03f8a0lw5azyz4-parity-1.10.2
```
