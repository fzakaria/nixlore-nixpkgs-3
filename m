From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: 2.10.2 -> 2.10.3
Date: Tue, 17 Apr 2018 04:27:16 +0000
Message-ID: <39039.c381835629@nixpkgs.nixlore.dev>
In-Reply-To: <39039@nixpkgs.nixlore.dev>
References: <39039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39039#issuecomment-381835629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39039&attempt_id=eaf08bfb-d2f1-4e83-af6e-fddf33aa1af7)

Attempted: pqiv

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8dggjj9h1x0zgjags3avfrmdngljjg1f-pqiv-2.10.3
shrinking /nix/store/8dggjj9h1x0zgjags3avfrmdngljjg1f-pqiv-2.10.3/bin/pqiv
gzipping man pages under /nix/store/8dggjj9h1x0zgjags3avfrmdngljjg1f-pqiv-2.10.3/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8dggjj9h1x0zgjags3avfrmdngljjg1f-pqiv-2.10.3/bin
patching script interpreter paths in /nix/store/8dggjj9h1x0zgjags3avfrmdngljjg1f-pqiv-2.10.3
checking for references to /build in /nix/store/8dggjj9h1x0zgjags3avfrmdngljjg1f-pqiv-2.10.3...
/nix/store/8dggjj9h1x0zgjags3avfrmdngljjg1f-pqiv-2.10.3
```
