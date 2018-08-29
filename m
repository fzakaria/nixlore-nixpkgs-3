From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 20:56:34 +0000
Message-ID: <45764.c417103002@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417103002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=c9de835c-b5b1-463a-9719-351539afbcb6)

Attempted: pango

Partial log (click to expand)
```
shrinking /nix/store/p8fcljdqdm1i5qsgz2hkrrh7wbzqz57n-pango-1.42.4/lib/libpango-1.0.so.0.4200.3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p8fcljdqdm1i5qsgz2hkrrh7wbzqz57n-pango-1.42.4/lib  /nix/store/p8fcljdqdm1i5qsgz2hkrrh7wbzqz57n-pango-1.42.4/libexec
patching script interpreter paths in /nix/store/p8fcljdqdm1i5qsgz2hkrrh7wbzqz57n-pango-1.42.4
checking for references to /build in /nix/store/p8fcljdqdm1i5qsgz2hkrrh7wbzqz57n-pango-1.42.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/mvvr12dqp4kn4xqymymsc3g8qms5dayj-pango-1.42.4-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mvvr12dqp4kn4xqymymsc3g8qms5dayj-pango-1.42.4-devdoc
checking for references to /build in /nix/store/mvvr12dqp4kn4xqymymsc3g8qms5dayj-pango-1.42.4-devdoc...
/nix/store/cv9jmav4hgd9w8hr425fwhclymscw2yh-pango-1.42.4-bin
```
