From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.5 -> 3.6
Date: Thu, 24 May 2018 23:54:52 +0000
Message-ID: <41064.c391900619@nixpkgs.nixlore.dev>
In-Reply-To: <41064@nixpkgs.nixlore.dev>
References: <41064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41064#issuecomment-391900619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41064&attempt_id=ce58bfa1-cb53-44c4-b131-328301782efc)

Attempted: googler

Partial log (click to expand)
```
rm -f googler.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j4h3gxrjzx798n8qrpk6l4v2a2k3awvm-googler-3.6
gzipping man pages under /nix/store/j4h3gxrjzx798n8qrpk6l4v2a2k3awvm-googler-3.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j4h3gxrjzx798n8qrpk6l4v2a2k3awvm-googler-3.6/bin
patching script interpreter paths in /nix/store/j4h3gxrjzx798n8qrpk6l4v2a2k3awvm-googler-3.6
/nix/store/j4h3gxrjzx798n8qrpk6l4v2a2k3awvm-googler-3.6/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/j4h3gxrjzx798n8qrpk6l4v2a2k3awvm-googler-3.6...
/nix/store/j4h3gxrjzx798n8qrpk6l4v2a2k3awvm-googler-3.6
```
