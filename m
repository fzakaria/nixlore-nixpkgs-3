From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Add openal support
Date: Sun, 25 Mar 2018 09:31:25 +0000
Message-ID: <37745.c375957087@nixpkgs.nixlore.dev>
In-Reply-To: <37745@nixpkgs.nixlore.dev>
References: <37745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37745#issuecomment-375957087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37745&attempt_id=d86aec81-11d9-4c03-9410-a4efa9b72fbd)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y08v6s8qs5ibpah8x8wyh8hgic0c2n8j-mpv-0.27.2
shrinking /nix/store/y08v6s8qs5ibpah8x8wyh8hgic0c2n8j-mpv-0.27.2/bin/.mpv-wrapped
shrinking /nix/store/y08v6s8qs5ibpah8x8wyh8hgic0c2n8j-mpv-0.27.2/lib/libmpv.so.1.25.0
gzipping man pages under /nix/store/y08v6s8qs5ibpah8x8wyh8hgic0c2n8j-mpv-0.27.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y08v6s8qs5ibpah8x8wyh8hgic0c2n8j-mpv-0.27.2/lib  /nix/store/y08v6s8qs5ibpah8x8wyh8hgic0c2n8j-mpv-0.27.2/bin
patching script interpreter paths in /nix/store/y08v6s8qs5ibpah8x8wyh8hgic0c2n8j-mpv-0.27.2
checking for references to /build in /nix/store/y08v6s8qs5ibpah8x8wyh8hgic0c2n8j-mpv-0.27.2...
/nix/store/y08v6s8qs5ibpah8x8wyh8hgic0c2n8j-mpv-0.27.2
```
