From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Add openal support
Date: Mon, 26 Mar 2018 16:29:29 +0000
Message-ID: <37745.c376227812@nixpkgs.nixlore.dev>
In-Reply-To: <37745@nixpkgs.nixlore.dev>
References: <37745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37745#issuecomment-376227812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37745&attempt_id=09f136cf-2dda-4ac4-acd1-408d072be537)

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
