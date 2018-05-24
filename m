From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: 1.1.2 -> 1.1.3
Date: Thu, 24 May 2018 21:54:06 +0000
Message-ID: <41056.c391877912@nixpkgs.nixlore.dev>
In-Reply-To: <41056@nixpkgs.nixlore.dev>
References: <41056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41056#issuecomment-391877912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41056&attempt_id=b796636e-bcea-43e2-905d-2d77a9a67ff0)

Attempted: nanomsg

Partial log (click to expand)
```
-- Installing: /nix/store/ixs53g4hgmjsapmv98rhp13dxnia80v7-nanomsg-1.1.3/lib/cmake/nanomsg/nanomsg-config-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ixs53g4hgmjsapmv98rhp13dxnia80v7-nanomsg-1.1.3
shrinking /nix/store/ixs53g4hgmjsapmv98rhp13dxnia80v7-nanomsg-1.1.3/bin/nanocat
shrinking /nix/store/ixs53g4hgmjsapmv98rhp13dxnia80v7-nanomsg-1.1.3/lib/libnanomsg.so.5.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ixs53g4hgmjsapmv98rhp13dxnia80v7-nanomsg-1.1.3/lib  /nix/store/ixs53g4hgmjsapmv98rhp13dxnia80v7-nanomsg-1.1.3/bin
patching script interpreter paths in /nix/store/ixs53g4hgmjsapmv98rhp13dxnia80v7-nanomsg-1.1.3
checking for references to /build in /nix/store/ixs53g4hgmjsapmv98rhp13dxnia80v7-nanomsg-1.1.3...
/nix/store/ixs53g4hgmjsapmv98rhp13dxnia80v7-nanomsg-1.1.3
```
