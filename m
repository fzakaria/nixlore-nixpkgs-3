From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: 3.8.0 -> 3.8.4
Date: Tue, 27 Feb 2018 14:49:02 +0000
Message-ID: <35857.c368902474@nixpkgs.nixlore.dev>
In-Reply-To: <35857@nixpkgs.nixlore.dev>
References: <35857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35857#issuecomment-368902474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35857&attempt_id=7e476685-a7ea-483b-969b-b3a90383bb0c)

Partial log (click to expand)
```
shrinking /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4/lib/mlterm/libind_kannada.so
shrinking /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4/lib/mlterm/libind_punjabi.so
shrinking /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4/lib/libmlterm_coreotl.so
shrinking /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4/lib/libmef.so.1.0.0
gzipping man pages under /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4/lib  /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4/libexec  /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4/bin 
patching script interpreter paths in /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4
checking for references to /tmp/nix-build-mlterm-3.8.4.drv-0 in /nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4...
/nix/store/hl028yiknrqbkp4i12nn0nibr41rwgvn-mlterm-3.8.4
```
