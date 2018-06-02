From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-audit: init at 0.1
Date: Sat, 02 Jun 2018 17:49:45 +0000
Message-ID: <41370.c394104777@nixpkgs.nixlore.dev>
In-Reply-To: <41370@nixpkgs.nixlore.dev>
References: <41370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41370#issuecomment-394104777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41370&attempt_id=0dc4583c-78d1-4884-81f0-c2a42f34a3a6)

Attempted: passExtensions.pass-audit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fff9rc6qdkpg52cfi7x8538888iqqmsj-pass-audit-0.1
gzipping man pages under /nix/store/fff9rc6qdkpg52cfi7x8538888iqqmsj-pass-audit-0.1/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fff9rc6qdkpg52cfi7x8538888iqqmsj-pass-audit-0.1/lib
patching script interpreter paths in /nix/store/fff9rc6qdkpg52cfi7x8538888iqqmsj-pass-audit-0.1
/nix/store/fff9rc6qdkpg52cfi7x8538888iqqmsj-pass-audit-0.1/lib/password-store/extensions/audit.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/fff9rc6qdkpg52cfi7x8538888iqqmsj-pass-audit-0.1/lib/password-store/audit/audit.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/lmp2mwqi3z40qhd6nypsg80q978702p3-python3-3.6.5-env/bin/python3"
checking for references to /build in /nix/store/fff9rc6qdkpg52cfi7x8538888iqqmsj-pass-audit-0.1...
/nix/store/fff9rc6qdkpg52cfi7x8538888iqqmsj-pass-audit-0.1
```
