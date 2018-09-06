From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.46 -> 5.49
Date: Thu, 06 Sep 2018 17:36:25 +0000
Message-ID: <46172.c419179235@nixpkgs.nixlore.dev>
In-Reply-To: <46172@nixpkgs.nixlore.dev>
References: <46172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46172#issuecomment-419179235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46172&attempt_id=c4ce05a5-2ddd-494d-9a28-f37800fd2521)

Attempted: stunnel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ngbgjwvnawr7cfqdwlnfc9lz499vl7nc-stunnel-5.49
shrinking /nix/store/ngbgjwvnawr7cfqdwlnfc9lz499vl7nc-stunnel-5.49/lib/stunnel/libstunnel.so
shrinking /nix/store/ngbgjwvnawr7cfqdwlnfc9lz499vl7nc-stunnel-5.49/bin/stunnel
gzipping man pages under /nix/store/ngbgjwvnawr7cfqdwlnfc9lz499vl7nc-stunnel-5.49/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngbgjwvnawr7cfqdwlnfc9lz499vl7nc-stunnel-5.49/lib  /nix/store/ngbgjwvnawr7cfqdwlnfc9lz499vl7nc-stunnel-5.49/bin
patching script interpreter paths in /nix/store/ngbgjwvnawr7cfqdwlnfc9lz499vl7nc-stunnel-5.49
checking for references to /build in /nix/store/ngbgjwvnawr7cfqdwlnfc9lz499vl7nc-stunnel-5.49...
/nix/store/ngbgjwvnawr7cfqdwlnfc9lz499vl7nc-stunnel-5.49
```
