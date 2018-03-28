From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20170714 -> 20180325
Date: Wed, 28 Mar 2018 15:33:01 +0000
Message-ID: <38006.c376930419@nixpkgs.nixlore.dev>
In-Reply-To: <38006@nixpkgs.nixlore.dev>
References: <38006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38006#issuecomment-376930419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38006&attempt_id=ac1fec74-f657-4533-add3-419d629d1cb6)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xlgh06iiayz3f6svbqhdvnmhklvi4w3i-chirp-daily-20180325
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xlgh06iiayz3f6svbqhdvnmhklvi4w3i-chirp-daily-20180325/bin
patching script interpreter paths in /nix/store/xlgh06iiayz3f6svbqhdvnmhklvi4w3i-chirp-daily-20180325
/nix/store/xlgh06iiayz3f6svbqhdvnmhklvi4w3i-chirp-daily-20180325/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/xlgh06iiayz3f6svbqhdvnmhklvi4w3i-chirp-daily-20180325/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /build in /nix/store/xlgh06iiayz3f6svbqhdvnmhklvi4w3i-chirp-daily-20180325...
/nix/store/xlgh06iiayz3f6svbqhdvnmhklvi4w3i-chirp-daily-20180325
```
