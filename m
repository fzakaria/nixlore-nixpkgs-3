From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.10.1 -> 0.5.10.2
Date: Mon, 21 May 2018 03:06:30 +0000
Message-ID: <40861.c390541274@nixpkgs.nixlore.dev>
In-Reply-To: <40861@nixpkgs.nixlore.dev>
References: <40861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40861#issuecomment-390541274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40861&attempt_id=90e36d42-bbdc-4a17-bd49-0ab8e52080c6)

Attempted: dash

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dash-0.5.10.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/shdckmx580jc9c283dxlnl47gfj5lykc-dash-0.5.10.2
shrinking /nix/store/shdckmx580jc9c283dxlnl47gfj5lykc-dash-0.5.10.2/bin/dash
gzipping man pages under /nix/store/shdckmx580jc9c283dxlnl47gfj5lykc-dash-0.5.10.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/shdckmx580jc9c283dxlnl47gfj5lykc-dash-0.5.10.2/bin
patching script interpreter paths in /nix/store/shdckmx580jc9c283dxlnl47gfj5lykc-dash-0.5.10.2
checking for references to /build in /nix/store/shdckmx580jc9c283dxlnl47gfj5lykc-dash-0.5.10.2...
/nix/store/shdckmx580jc9c283dxlnl47gfj5lykc-dash-0.5.10.2
```
