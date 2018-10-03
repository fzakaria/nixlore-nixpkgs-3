From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osl: 1.9.9 -> 1.9.10
Date: Wed, 03 Oct 2018 12:29:37 +0000
Message-ID: <47742.c426619506@nixpkgs.nixlore.dev>
In-Reply-To: <47742@nixpkgs.nixlore.dev>
References: <47742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47742#issuecomment-426619506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47742&attempt_id=f9e453af-13fb-43d3-b7e5-320713189bd8)

Attempted: osl

Partial log (click to expand)
```
shrinking /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10/lib/liboslquery.so.1.9.10
shrinking /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10/bin/testshade
shrinking /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10/bin/testshade_dso
shrinking /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10/bin/oslinfo
shrinking /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10/bin/oslc
shrinking /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10/bin/testrender
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10/lib  /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10/bin
patching script interpreter paths in /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10
checking for references to /build in /nix/store/5qs6kf1p9qbbfzb8cvsxn5l6m0hhza7b-openshadinglanguage-1.9.10...
```
