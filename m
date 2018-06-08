From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.0.2 -> 13.0.3
Date: Fri, 08 Jun 2018 09:43:05 +0000
Message-ID: <41666.c395709329@nixpkgs.nixlore.dev>
In-Reply-To: <41666@nixpkgs.nixlore.dev>
References: <41666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41666#issuecomment-395709329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41666&attempt_id=2098506c-bdba-4f0c-aac8-c2a11ab11add)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lv9bcqzhc2n6h5cvi0pi5ahhmfx1r38q-nextcloud-13.0.3
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lv9bcqzhc2n6h5cvi0pi5ahhmfx1r38q-nextcloud-13.0.3/lib
patching script interpreter paths in /nix/store/lv9bcqzhc2n6h5cvi0pi5ahhmfx1r38q-nextcloud-13.0.3
checking for references to /build in /nix/store/lv9bcqzhc2n6h5cvi0pi5ahhmfx1r38q-nextcloud-13.0.3...
/nix/store/lv9bcqzhc2n6h5cvi0pi5ahhmfx1r38q-nextcloud-13.0.3
```
