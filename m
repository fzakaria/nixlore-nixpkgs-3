From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.03 -> 13.04
Date: Mon, 11 Jun 2018 20:45:08 +0000
Message-ID: <41859.c396381211@nixpkgs.nixlore.dev>
In-Reply-To: <41859@nixpkgs.nixlore.dev>
References: <41859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41859#issuecomment-396381211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41859&attempt_id=f20f9c3e-c2b0-4c3b-9fa2-d5d4666d0332)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w95g80xs681p3lj946rsffbqxj1zp6sx-nextcloud-13.0.4
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w95g80xs681p3lj946rsffbqxj1zp6sx-nextcloud-13.0.4/lib
patching script interpreter paths in /nix/store/w95g80xs681p3lj946rsffbqxj1zp6sx-nextcloud-13.0.4
checking for references to /build in /nix/store/w95g80xs681p3lj946rsffbqxj1zp6sx-nextcloud-13.0.4...
/nix/store/w95g80xs681p3lj946rsffbqxj1zp6sx-nextcloud-13.0.4
```
