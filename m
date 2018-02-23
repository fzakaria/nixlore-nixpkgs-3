From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golint: 20160428 -> 20180208
Date: Fri, 23 Feb 2018 04:34:04 +0000
Message-ID: <35375.c367907056@nixpkgs.nixlore.dev>
In-Reply-To: <35375@nixpkgs.nixlore.dev>
References: <35375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35375#issuecomment-367907056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35375&attempt_id=e0d821b9-92c7-4c87-9928-0aa11cfd0bc3)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f5g4pgmgd2hkplzv4w0vindhc8syg1a6-lint-20180208-e14d9b0-bin/bin 
patching script interpreter paths in /nix/store/f5g4pgmgd2hkplzv4w0vindhc8syg1a6-lint-20180208-e14d9b0-bin
checking for references to /tmp/nix-build-lint-20180208-e14d9b0.drv-0 in /nix/store/f5g4pgmgd2hkplzv4w0vindhc8syg1a6-lint-20180208-e14d9b0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/6ya5r507dyhf47z08hq8hl1p8026bfhp-lint-20180208-e14d9b0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6ya5r507dyhf47z08hq8hl1p8026bfhp-lint-20180208-e14d9b0
checking for references to /tmp/nix-build-lint-20180208-e14d9b0.drv-0 in /nix/store/6ya5r507dyhf47z08hq8hl1p8026bfhp-lint-20180208-e14d9b0...
/nix/store/f5g4pgmgd2hkplzv4w0vindhc8syg1a6-lint-20180208-e14d9b0-bin
```
