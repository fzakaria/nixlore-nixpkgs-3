From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krakenx: 0.0.1 -> 0.0.3
Date: Mon, 17 Sep 2018 22:38:24 +0000
Message-ID: <46808.c422194733@nixpkgs.nixlore.dev>
In-Reply-To: <46808@nixpkgs.nixlore.dev>
References: <46808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46808#issuecomment-422194733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46808&attempt_id=d1a907f6-7948-494c-ae75-0357165e3185)

Attempted: krakenx

Partial log (click to expand)
```
/build/krakenx-0.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xb291r08b30gdz75i6dsca6ia9c0jsix-krakenx-0.0.3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xb291r08b30gdz75i6dsca6ia9c0jsix-krakenx-0.0.3/lib  /nix/store/xb291r08b30gdz75i6dsca6ia9c0jsix-krakenx-0.0.3/bin
patching script interpreter paths in /nix/store/xb291r08b30gdz75i6dsca6ia9c0jsix-krakenx-0.0.3
checking for references to /build in /nix/store/xb291r08b30gdz75i6dsca6ia9c0jsix-krakenx-0.0.3...
wrapping `/nix/store/xb291r08b30gdz75i6dsca6ia9c0jsix-krakenx-0.0.3/bin/colctl'...
wrapping `/nix/store/xb291r08b30gdz75i6dsca6ia9c0jsix-krakenx-0.0.3/bin/colctl.py'...
/nix/store/xb291r08b30gdz75i6dsca6ia9c0jsix-krakenx-0.0.3
```
