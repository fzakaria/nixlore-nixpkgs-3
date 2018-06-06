From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pstoedit: 3.71 -> 3.73
Date: Wed, 06 Jun 2018 05:31:52 +0000
Message-ID: <41528.c394945104@nixpkgs.nixlore.dev>
In-Reply-To: <41528@nixpkgs.nixlore.dev>
References: <41528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41528#issuecomment-394945104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41528&attempt_id=c3fb98a7-9c65-4ee0-b627-fc87610850ee)

Attempted: pstoedit

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2bkll6bs8jslwbyn98vwv0vi9v0zpbdx-pstoedit-3.73/lib  /nix/store/2bkll6bs8jslwbyn98vwv0vi9v0zpbdx-pstoedit-3.73/bin
patching script interpreter paths in /nix/store/2bkll6bs8jslwbyn98vwv0vi9v0zpbdx-pstoedit-3.73
checking for references to /build in /nix/store/2bkll6bs8jslwbyn98vwv0vi9v0zpbdx-pstoedit-3.73...
shrinking RPATHs of ELF executables and libraries in /nix/store/cbfpl973sacn664a1d3xhl6xij4bxgcq-pstoedit-3.73-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cbfpl973sacn664a1d3xhl6xij4bxgcq-pstoedit-3.73-dev/lib
patching script interpreter paths in /nix/store/cbfpl973sacn664a1d3xhl6xij4bxgcq-pstoedit-3.73-dev
checking for references to /build in /nix/store/cbfpl973sacn664a1d3xhl6xij4bxgcq-pstoedit-3.73-dev...
/nix/store/2bkll6bs8jslwbyn98vwv0vi9v0zpbdx-pstoedit-3.73
```
