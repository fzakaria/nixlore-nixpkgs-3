From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblangtag: bump to CLDR 33.1 unicode data
Date: Tue, 04 Sep 2018 17:24:03 +0000
Message-ID: <46050.c418450699@nixpkgs.nixlore.dev>
In-Reply-To: <46050@nixpkgs.nixlore.dev>
References: <46050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46050#issuecomment-418450699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46050&attempt_id=72b957bc-4ad2-4ea5-8ba2-cd564031cb42)

Attempted: liblangtag

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cp6ja1q98g6wcs26qx9cjzap1il8mz61-liblangtag-0.6.1
shrinking /nix/store/cp6ja1q98g6wcs26qx9cjzap1il8mz61-liblangtag-0.6.1/lib/liblangtag-gobject.so.0.3.0
shrinking /nix/store/cp6ja1q98g6wcs26qx9cjzap1il8mz61-liblangtag-0.6.1/lib/liblangtag/liblangtag-ext-ldml-u.so
shrinking /nix/store/cp6ja1q98g6wcs26qx9cjzap1il8mz61-liblangtag-0.6.1/lib/liblangtag/liblangtag-ext-ldml-t.so
shrinking /nix/store/cp6ja1q98g6wcs26qx9cjzap1il8mz61-liblangtag-0.6.1/lib/liblangtag.so.1.4.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cp6ja1q98g6wcs26qx9cjzap1il8mz61-liblangtag-0.6.1/lib
patching script interpreter paths in /nix/store/cp6ja1q98g6wcs26qx9cjzap1il8mz61-liblangtag-0.6.1
checking for references to /build in /nix/store/cp6ja1q98g6wcs26qx9cjzap1il8mz61-liblangtag-0.6.1...
/nix/store/cp6ja1q98g6wcs26qx9cjzap1il8mz61-liblangtag-0.6.1
```
