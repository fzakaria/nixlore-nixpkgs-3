From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.4 -> 2.2.5
Date: Fri, 23 Feb 2018 09:00:52 +0000
Message-ID: <35386.c367949882@nixpkgs.nixlore.dev>
In-Reply-To: <35386@nixpkgs.nixlore.dev>
References: <35386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35386#issuecomment-367949882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35386&attempt_id=ad6fe502-7230-40fb-804b-3933acd11116)

Partial log (click to expand)
```
unpacking source archive /nix/store/274ybwcy66hgy7kpw2h5a06pvwizp6qf-gnupg-2.2.5.tar.bz2
source root is gnupg-2.2.5
setting SOURCE_DATE_EPOCH to timestamp 1519310206 of file gnupg-2.2.5/ChangeLog
patching sources
applying patch /nix/store/l4dddswgwcnf925c5r3zkaay38wc7j44-fix-libusb-include-path.patch
patching file configure
patch: **** malformed patch at line 12:         CPPFLAGS="-I${_incdir} ${CPPFLAGS}"

builder for '/nix/store/ilkb7b8hs8fnmckn7c3wfyj10p2k3yq0-gnupg-2.2.5.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ilkb7b8hs8fnmckn7c3wfyj10p2k3yq0-gnupg-2.2.5.drv' failed
```
