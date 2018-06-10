From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.0.9 update patches
Date: Sun, 10 Jun 2018 13:44:08 +0000
Message-ID: <41754.c396050127@nixpkgs.nixlore.dev>
In-Reply-To: <41754@nixpkgs.nixlore.dev>
References: <41754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41754#issuecomment-396050127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41754&attempt_id=52c569fd-0167-488c-a3c1-829f8dfd06d3)

Attempted: libtiff

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/q47vqf7d02a0f9670ggyqmsq89rcy64c-libtiff-4.0.9-man
gzipping man pages under /nix/store/q47vqf7d02a0f9670ggyqmsq89rcy64c-libtiff-4.0.9-man/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q47vqf7d02a0f9670ggyqmsq89rcy64c-libtiff-4.0.9-man
checking for references to /build in /nix/store/q47vqf7d02a0f9670ggyqmsq89rcy64c-libtiff-4.0.9-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/p0kjn7p20azaiq3bz0wni6jn9dz85vk3-libtiff-4.0.9-doc
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p0kjn7p20azaiq3bz0wni6jn9dz85vk3-libtiff-4.0.9-doc
checking for references to /build in /nix/store/p0kjn7p20azaiq3bz0wni6jn9dz85vk3-libtiff-4.0.9-doc...
/nix/store/jimdbnran3h5xb4nwahvxqlfgjlr33ww-libtiff-4.0.9-bin
```
