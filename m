From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-import: fix environment bugs
Date: Sat, 02 Jun 2018 17:37:21 +0000
Message-ID: <41371.c394104086@nixpkgs.nixlore.dev>
In-Reply-To: <41371@nixpkgs.nixlore.dev>
References: <41371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41371#issuecomment-394104086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41371&attempt_id=096e910d-ca40-4855-ab19-b499a0baca4e)

Attempted: passExtensions.pass-import

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ivxckcywwhl8mfxkn0g2zlqi4h27a141-pass-import-2.2
gzipping man pages under /nix/store/ivxckcywwhl8mfxkn0g2zlqi4h27a141-pass-import-2.2/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ivxckcywwhl8mfxkn0g2zlqi4h27a141-pass-import-2.2/lib
patching script interpreter paths in /nix/store/ivxckcywwhl8mfxkn0g2zlqi4h27a141-pass-import-2.2
/nix/store/ivxckcywwhl8mfxkn0g2zlqi4h27a141-pass-import-2.2/lib/password-store/extensions/import.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/ivxckcywwhl8mfxkn0g2zlqi4h27a141-pass-import-2.2/lib/password-store/import/import.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sjhraxgsdinr6crg8wahcs9j6x24hlcz-python3-3.6.5-env/bin/python3"
checking for references to /build in /nix/store/ivxckcywwhl8mfxkn0g2zlqi4h27a141-pass-import-2.2...
/nix/store/ivxckcywwhl8mfxkn0g2zlqi4h27a141-pass-import-2.2
```
