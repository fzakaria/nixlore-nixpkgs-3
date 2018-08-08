From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sratom: 0.6.0 -> 0.6.2
Date: Wed, 08 Aug 2018 16:45:51 +0000
Message-ID: <44695.c411474017@nixpkgs.nixlore.dev>
In-Reply-To: <44695@nixpkgs.nixlore.dev>
References: <44695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44695#issuecomment-411474017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44695&attempt_id=f0cf8811-101d-413d-baa0-9b1e124fb97c)

Attempted: sratom

Partial log (click to expand)
```
Waf: Running `/sbin/ldconfig /nix/store/hahcws214mhcb92f8gdwpihwjig25f3i-sratom-0.6.2/lib'
Build commands will be stored in build/compile_commands.json
'install' finished successfully (0.024s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hahcws214mhcb92f8gdwpihwjig25f3i-sratom-0.6.2
shrinking /nix/store/hahcws214mhcb92f8gdwpihwjig25f3i-sratom-0.6.2/lib/libsratom-0.so.0.6.2
strip is /nix/store/mfb9sfjif6nzka0p3mzs442xcx4338jx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hahcws214mhcb92f8gdwpihwjig25f3i-sratom-0.6.2/lib
patching script interpreter paths in /nix/store/hahcws214mhcb92f8gdwpihwjig25f3i-sratom-0.6.2
checking for references to /build in /nix/store/hahcws214mhcb92f8gdwpihwjig25f3i-sratom-0.6.2...
```
