From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unoconv: fix reference to libreoffice
Date: Thu, 04 Oct 2018 05:54:55 +0000
Message-ID: <47847.c426893983@nixpkgs.nixlore.dev>
In-Reply-To: <47847@nixpkgs.nixlore.dev>
References: <47847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47847#issuecomment-426893983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47847&attempt_id=580f946b-129b-40f4-9acb-4979b7412849)

Attempted: unoconv

Partial log (click to expand)
```
ln -sf unoconv /nix/store/3ia4w6mgp2s47gc4dgqbl27zlv3sc8pv-unoconv-0.6/bin/odt2sdw
ln -sf unoconv /nix/store/3ia4w6mgp2s47gc4dgqbl27zlv3sc8pv-unoconv-0.6/bin/odt2sxw
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3ia4w6mgp2s47gc4dgqbl27zlv3sc8pv-unoconv-0.6
gzipping man pages under /nix/store/3ia4w6mgp2s47gc4dgqbl27zlv3sc8pv-unoconv-0.6/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ia4w6mgp2s47gc4dgqbl27zlv3sc8pv-unoconv-0.6/bin
patching script interpreter paths in /nix/store/3ia4w6mgp2s47gc4dgqbl27zlv3sc8pv-unoconv-0.6
checking for references to /build in /nix/store/3ia4w6mgp2s47gc4dgqbl27zlv3sc8pv-unoconv-0.6...
/nix/store/3ia4w6mgp2s47gc4dgqbl27zlv3sc8pv-unoconv-0.6
```
