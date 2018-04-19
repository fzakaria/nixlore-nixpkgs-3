From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6 -> 0.7
Date: Thu, 19 Apr 2018 17:02:40 +0000
Message-ID: <39003.c382809311@nixpkgs.nixlore.dev>
In-Reply-To: <39003@nixpkgs.nixlore.dev>
References: <39003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39003#issuecomment-382809311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39003&attempt_id=c413c122-ab23-4f7c-b953-c3c4c34a1858)

Attempted: carnix

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vg503p9xl1xcxmbm26flxq5svc0ds014-rust_carnix-0.7.2
shrinking /nix/store/vg503p9xl1xcxmbm26flxq5svc0ds014-rust_carnix-0.7.2/bin/cargo-generate-nixfile
shrinking /nix/store/vg503p9xl1xcxmbm26flxq5svc0ds014-rust_carnix-0.7.2/bin/carnix
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vg503p9xl1xcxmbm26flxq5svc0ds014-rust_carnix-0.7.2/lib  /nix/store/vg503p9xl1xcxmbm26flxq5svc0ds014-rust_carnix-0.7.2/bin
patching script interpreter paths in /nix/store/vg503p9xl1xcxmbm26flxq5svc0ds014-rust_carnix-0.7.2
checking for references to /build in /nix/store/vg503p9xl1xcxmbm26flxq5svc0ds014-rust_carnix-0.7.2...
/nix/store/vg503p9xl1xcxmbm26flxq5svc0ds014-rust_carnix-0.7.2
```
