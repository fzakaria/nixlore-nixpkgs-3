From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspell3: add missing isocodes dep
Date: Wed, 21 Mar 2018 15:40:24 +0000
Message-ID: <37576.c374983685@nixpkgs.nixlore.dev>
In-Reply-To: <37576@nixpkgs.nixlore.dev>
References: <37576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37576#issuecomment-374983685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37576&attempt_id=69a77c49-89af-41df-a5d1-302b867bede9)

Attempted: gtkspell3

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/av03xapidvclz9d3zr1as6nzlmimsmnd-gtkspell-3.0.9/share/gtk-doc
rmdir: failed to remove '/nix/store/av03xapidvclz9d3zr1as6nzlmimsmnd-gtkspell-3.0.9/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/av03xapidvclz9d3zr1as6nzlmimsmnd-gtkspell-3.0.9
shrinking /nix/store/av03xapidvclz9d3zr1as6nzlmimsmnd-gtkspell-3.0.9/lib/libgtkspell3-3.so.0.2.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/av03xapidvclz9d3zr1as6nzlmimsmnd-gtkspell-3.0.9/lib
patching script interpreter paths in /nix/store/av03xapidvclz9d3zr1as6nzlmimsmnd-gtkspell-3.0.9
checking for references to /build in /nix/store/av03xapidvclz9d3zr1as6nzlmimsmnd-gtkspell-3.0.9...
/nix/store/av03xapidvclz9d3zr1as6nzlmimsmnd-gtkspell-3.0.9
```
