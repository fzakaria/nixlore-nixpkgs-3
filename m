From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.12 -> 4.12.1
Date: Fri, 21 Sep 2018 06:05:13 +0000
Message-ID: <47088.c423423452@nixpkgs.nixlore.dev>
In-Reply-To: <47088@nixpkgs.nixlore.dev>
References: <47088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47088#issuecomment-423423452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47088&attempt_id=3e6ba002-9299-4156-9896-89843444365a)

Attempted: openscad

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/45s8xbsi00bmhdl0r12yh46cvagjcpxg-openscad-2018.04-git
shrinking /nix/store/45s8xbsi00bmhdl0r12yh46cvagjcpxg-openscad-2018.04-git/bin/openscad
gzipping man pages under /nix/store/45s8xbsi00bmhdl0r12yh46cvagjcpxg-openscad-2018.04-git/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/45s8xbsi00bmhdl0r12yh46cvagjcpxg-openscad-2018.04-git/bin
patching script interpreter paths in /nix/store/45s8xbsi00bmhdl0r12yh46cvagjcpxg-openscad-2018.04-git
checking for references to /build in /nix/store/45s8xbsi00bmhdl0r12yh46cvagjcpxg-openscad-2018.04-git...
postPatchMkspecs
/nix/store/45s8xbsi00bmhdl0r12yh46cvagjcpxg-openscad-2018.04-git
```
