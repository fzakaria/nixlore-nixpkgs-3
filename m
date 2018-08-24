From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 0.7.17 -> 0.7.18
Date: Fri, 24 Aug 2018 18:37:42 +0000
Message-ID: <45601.c415846286@nixpkgs.nixlore.dev>
In-Reply-To: <45601@nixpkgs.nixlore.dev>
References: <45601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45601#issuecomment-415846286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45601&attempt_id=d09357f5-c848-4983-9d9a-ef5995a49ced)

Attempted: duplicity

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18
shrinking /nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18/lib/python2.7/site-packages/duplicity/_librsync.so
gzipping man pages under /nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18/lib  /nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18/bin
patching script interpreter paths in /nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18
checking for references to /build in /nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18...
wrapping `/nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18/bin/.rdiffdir-wrapped'...
wrapping `/nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18/bin/..duplicity-wrapped-wrapped'...
/nix/store/y7i3c5x19spxycpn1nwdmcwkcdwkcijd-duplicity-0.7.18
```
