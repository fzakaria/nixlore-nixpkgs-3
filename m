From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scite: 3.7.5 -> 4.0.5
Date: Fri, 01 Jun 2018 10:18:52 +0000
Message-ID: <41345.c393838557@nixpkgs.nixlore.dev>
In-Reply-To: <41345@nixpkgs.nixlore.dev>
References: <41345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41345#issuecomment-393838557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41345&attempt_id=b92434bc-327d-46b6-b378-257b0118cf9b)

Attempted: scite

Partial log (click to expand)
```
install -m 644 ./Sci48M.png /nix/store/zpnjkrp1d1yz4bpl20s8k5ycy9hy8bkm-scite-4.0.5//share/pixmaps/Sci48M.png
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zpnjkrp1d1yz4bpl20s8k5ycy9hy8bkm-scite-4.0.5
shrinking /nix/store/zpnjkrp1d1yz4bpl20s8k5ycy9hy8bkm-scite-4.0.5/bin/SciTE
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpnjkrp1d1yz4bpl20s8k5ycy9hy8bkm-scite-4.0.5/bin
patching script interpreter paths in /nix/store/zpnjkrp1d1yz4bpl20s8k5ycy9hy8bkm-scite-4.0.5
checking for references to /build in /nix/store/zpnjkrp1d1yz4bpl20s8k5ycy9hy8bkm-scite-4.0.5...
/nix/store/zpnjkrp1d1yz4bpl20s8k5ycy9hy8bkm-scite-4.0.5
```
