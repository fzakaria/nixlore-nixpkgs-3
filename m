From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja: 1.21.0 -> 1.21.1
Date: Mon, 14 May 2018 12:38:03 +0000
Message-ID: <40497.c388801766@nixpkgs.nixlore.dev>
In-Reply-To: <40497@nixpkgs.nixlore.dev>
References: <40497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40497#issuecomment-388801766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40497&attempt_id=2f35696a-36b2-4bcf-a8a7-29d6e5d614e2)

Attempted: mate.caja

Partial log (click to expand)
```
shrinking /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1/lib/libcaja-extension.so.1.4.0
shrinking /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1/bin/.caja-wrapped
shrinking /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1/bin/.caja-file-management-properties-wrapped
shrinking /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1/bin/.caja-autorun-software-wrapped
shrinking /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1/bin/.caja-connect-server-wrapped
gzipping man pages under /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1/lib  /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1/bin
patching script interpreter paths in /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1
checking for references to /build in /nix/store/vpa6y0jj5wa85md64941j0mmd5h8w269-caja-1.21.1...
```
