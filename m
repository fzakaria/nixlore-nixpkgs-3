From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.2 -> 0.4.0
Date: Tue, 12 Jun 2018 08:53:11 +0000
Message-ID: <41863.c396516231@nixpkgs.nixlore.dev>
In-Reply-To: <41863@nixpkgs.nixlore.dev>
References: <41863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41863#issuecomment-396516231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41863&attempt_id=5eb0136c-c801-431c-939e-afe5f80baa7c)

Attempted: sit

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kpjvg0c0v05h69a94hjdyjpdxlnzka6q-sit-0.4.0
shrinking /nix/store/kpjvg0c0v05h69a94hjdyjpdxlnzka6q-sit-0.4.0/bin/sit
shrinking /nix/store/kpjvg0c0v05h69a94hjdyjpdxlnzka6q-sit-0.4.0/bin/sit-web
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpjvg0c0v05h69a94hjdyjpdxlnzka6q-sit-0.4.0/bin
patching script interpreter paths in /nix/store/kpjvg0c0v05h69a94hjdyjpdxlnzka6q-sit-0.4.0
checking for references to /build in /nix/store/kpjvg0c0v05h69a94hjdyjpdxlnzka6q-sit-0.4.0...
/nix/store/kpjvg0c0v05h69a94hjdyjpdxlnzka6q-sit-0.4.0
```
