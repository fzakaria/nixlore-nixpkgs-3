From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parity: 1.9.7 -> 1.10.6 [SECURITY UPDATES]
Date: Wed, 06 Jun 2018 13:30:22 +0000
Message-ID: <41578.c395068795@nixpkgs.nixlore.dev>
In-Reply-To: <41578@nixpkgs.nixlore.dev>
References: <41578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41578#issuecomment-395068795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41578&attempt_id=af850f8c-aabf-4567-aa69-f2a58e285eea)

Attempted: parity

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/15n8qlfvrqyxdc3l8whnk3hm3blq7wqw-parity-1.10.6
shrinking /nix/store/15n8qlfvrqyxdc3l8whnk3hm3blq7wqw-parity-1.10.6/bin/parity
shrinking /nix/store/15n8qlfvrqyxdc3l8whnk3hm3blq7wqw-parity-1.10.6/bin/librlp_derive.so
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/15n8qlfvrqyxdc3l8whnk3hm3blq7wqw-parity-1.10.6/bin
patching script interpreter paths in /nix/store/15n8qlfvrqyxdc3l8whnk3hm3blq7wqw-parity-1.10.6
checking for references to /build in /nix/store/15n8qlfvrqyxdc3l8whnk3hm3blq7wqw-parity-1.10.6...
/nix/store/15n8qlfvrqyxdc3l8whnk3hm3blq7wqw-parity-1.10.6
```
