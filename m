From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pstoedit: patch to ensure gs-9.22 compatibilty
Date: Tue, 10 Jul 2018 22:51:56 +0000
Message-ID: <43280.c403990849@nixpkgs.nixlore.dev>
In-Reply-To: <43280@nixpkgs.nixlore.dev>
References: <43280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43280#issuecomment-403990849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43280&attempt_id=041d5a94-7e29-41b4-94da-1f568daafb88)

Attempted: pstoedit

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/laff6h9nb2mdh74qai6i1cb4fl9b7llf-pstoedit-3.73/lib  /nix/store/laff6h9nb2mdh74qai6i1cb4fl9b7llf-pstoedit-3.73/bin
patching script interpreter paths in /nix/store/laff6h9nb2mdh74qai6i1cb4fl9b7llf-pstoedit-3.73
checking for references to /build in /nix/store/laff6h9nb2mdh74qai6i1cb4fl9b7llf-pstoedit-3.73...
shrinking RPATHs of ELF executables and libraries in /nix/store/xmsrxf5bql4cizbf8vca9880ma9zahwr-pstoedit-3.73-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmsrxf5bql4cizbf8vca9880ma9zahwr-pstoedit-3.73-dev/lib
patching script interpreter paths in /nix/store/xmsrxf5bql4cizbf8vca9880ma9zahwr-pstoedit-3.73-dev
checking for references to /build in /nix/store/xmsrxf5bql4cizbf8vca9880ma9zahwr-pstoedit-3.73-dev...
/nix/store/laff6h9nb2mdh74qai6i1cb4fl9b7llf-pstoedit-3.73
```
