From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-import: 2.2 -> 2.3
Date: Sat, 21 Jul 2018 20:13:44 +0000
Message-ID: <43918.c406820866@nixpkgs.nixlore.dev>
In-Reply-To: <43918@nixpkgs.nixlore.dev>
References: <43918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43918#issuecomment-406820866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43918&attempt_id=f7b0ba98-0fc9-44fb-a1a7-c97fdf87229f)

Attempted: passExtensions.pass-import

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/30pqmynqni2whffvc1pgbdpn30fy5z4n-pass-import-2.3
gzipping man pages under /nix/store/30pqmynqni2whffvc1pgbdpn30fy5z4n-pass-import-2.3/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/30pqmynqni2whffvc1pgbdpn30fy5z4n-pass-import-2.3/lib
patching script interpreter paths in /nix/store/30pqmynqni2whffvc1pgbdpn30fy5z4n-pass-import-2.3
/nix/store/30pqmynqni2whffvc1pgbdpn30fy5z4n-pass-import-2.3/lib/password-store/extensions/import.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
/nix/store/30pqmynqni2whffvc1pgbdpn30fy5z4n-pass-import-2.3/lib/password-store/import/import.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/n46jm5fms8ms74908k2ai50vd71vziqz-python3-3.6.6-env/bin/python3"
checking for references to /build in /nix/store/30pqmynqni2whffvc1pgbdpn30fy5z4n-pass-import-2.3...
/nix/store/30pqmynqni2whffvc1pgbdpn30fy5z4n-pass-import-2.3
```
