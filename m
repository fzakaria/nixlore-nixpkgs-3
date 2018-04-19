From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.0.4 -> 2.6.1, fix ctags dependency
Date: Thu, 19 Apr 2018 18:15:07 +0000
Message-ID: <39166.c382831696@nixpkgs.nixlore.dev>
In-Reply-To: <39166@nixpkgs.nixlore.dev>
References: <39166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39166#issuecomment-382831696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39166&attempt_id=1c2ac53d-c03a-47c0-ab95-459678263fe8)

Attempted: gede

Partial log (click to expand)
```
Start it by running gede
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m7q84a278hcf5925hxb2122zv0k596fs-gede-2.6.1
shrinking /nix/store/m7q84a278hcf5925hxb2122zv0k596fs-gede-2.6.1/bin/.gede-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m7q84a278hcf5925hxb2122zv0k596fs-gede-2.6.1/bin
patching script interpreter paths in /nix/store/m7q84a278hcf5925hxb2122zv0k596fs-gede-2.6.1
checking for references to /build in /nix/store/m7q84a278hcf5925hxb2122zv0k596fs-gede-2.6.1...
/nix/store/m7q84a278hcf5925hxb2122zv0k596fs-gede-2.6.1
```
