From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sqlite: 3.22.0 -> 3.23.1
Date: Fri, 18 May 2018 18:40:45 +0000
Message-ID: <40626.c390296667@nixpkgs.nixlore.dev>
In-Reply-To: <40626@nixpkgs.nixlore.dev>
References: <40626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40626#issuecomment-390296667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40626&attempt_id=9ab8d968-7783-4284-a845-9d567495c4a4)

Attempted: sqlite, sqlite3_analyzer

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i046ynf99apv2y8277havwfp8vdmjy4p-sqlite3_analyzer-3.23.1
shrinking /nix/store/i046ynf99apv2y8277havwfp8vdmjy4p-sqlite3_analyzer-3.23.1/bin/sqlite3_analyzer
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i046ynf99apv2y8277havwfp8vdmjy4p-sqlite3_analyzer-3.23.1/bin
patching script interpreter paths in /nix/store/i046ynf99apv2y8277havwfp8vdmjy4p-sqlite3_analyzer-3.23.1
checking for references to /build in /nix/store/i046ynf99apv2y8277havwfp8vdmjy4p-sqlite3_analyzer-3.23.1...
/nix/store/b8rk7f8z4l32w1jfa6x6mp1yaydfki1h-sqlite-3.23.1-bin
/nix/store/i046ynf99apv2y8277havwfp8vdmjy4p-sqlite3_analyzer-3.23.1
```
