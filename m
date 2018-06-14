From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_min: 0.61.0 -> 0.65.0
Date: Thu, 14 Jun 2018 06:53:52 +0000
Message-ID: <41973.c397191043@nixpkgs.nixlore.dev>
In-Reply-To: <41973@nixpkgs.nixlore.dev>
References: <41973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41973#issuecomment-397191043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41973&attempt_id=e963a6c8-bb6c-4d9a-8d78-8ad0d79cdf6e)

Attempted: poppler_min

Partial log (click to expand)
```
shrinking /nix/store/rl5fzb807phqc11dmnqgs5gaq54n6vwb-poppler-min-0.65.0/lib/libpoppler.so.76.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rl5fzb807phqc11dmnqgs5gaq54n6vwb-poppler-min-0.65.0/lib
patching script interpreter paths in /nix/store/rl5fzb807phqc11dmnqgs5gaq54n6vwb-poppler-min-0.65.0
checking for references to /build in /nix/store/rl5fzb807phqc11dmnqgs5gaq54n6vwb-poppler-min-0.65.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/r3vvd26zqql9pzlrz63zp5p4lz67bqxs-poppler-min-0.65.0-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3vvd26zqql9pzlrz63zp5p4lz67bqxs-poppler-min-0.65.0-dev/lib
patching script interpreter paths in /nix/store/r3vvd26zqql9pzlrz63zp5p4lz67bqxs-poppler-min-0.65.0-dev
checking for references to /build in /nix/store/r3vvd26zqql9pzlrz63zp5p4lz67bqxs-poppler-min-0.65.0-dev...
```
