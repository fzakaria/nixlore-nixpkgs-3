From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: 1.33.1 -> 1.34.0
Date: Sat, 09 Jun 2018 07:31:30 +0000
Message-ID: <41739.c395947812@nixpkgs.nixlore.dev>
In-Reply-To: <41739@nixpkgs.nixlore.dev>
References: <41739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41739#issuecomment-395947812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41739&attempt_id=367ab7cd-b75c-45bf-b771-f8dbe1348afd)

Attempted: aria2

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hrlmha1pjzi4ndyblfrp56aqgg6yq3ha-aria2-1.34.0
shrinking /nix/store/hrlmha1pjzi4ndyblfrp56aqgg6yq3ha-aria2-1.34.0/bin/aria2c
gzipping man pages under /nix/store/hrlmha1pjzi4ndyblfrp56aqgg6yq3ha-aria2-1.34.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hrlmha1pjzi4ndyblfrp56aqgg6yq3ha-aria2-1.34.0/bin
patching script interpreter paths in /nix/store/hrlmha1pjzi4ndyblfrp56aqgg6yq3ha-aria2-1.34.0
checking for references to /build in /nix/store/hrlmha1pjzi4ndyblfrp56aqgg6yq3ha-aria2-1.34.0...
/nix/store/hrlmha1pjzi4ndyblfrp56aqgg6yq3ha-aria2-1.34.0
```
