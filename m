From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: init at 1.7
Date: Tue, 20 Feb 2018 20:02:03 +0000
Message-ID: <35230.c367101329@nixpkgs.nixlore.dev>
In-Reply-To: <35230@nixpkgs.nixlore.dev>
References: <35230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35230#issuecomment-367101329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35230&attempt_id=10abba76-2b8e-438b-87aa-f502cf1a53b8)

Partial log (click to expand)
```
rm -f bcal.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6kn7m607y54w74jpgdc3k6qzb1wwv04g-bcal-1.7
shrinking /nix/store/6kn7m607y54w74jpgdc3k6qzb1wwv04g-bcal-1.7/bin/bcal
gzipping man pages under /nix/store/6kn7m607y54w74jpgdc3k6qzb1wwv04g-bcal-1.7/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6kn7m607y54w74jpgdc3k6qzb1wwv04g-bcal-1.7/bin
patching script interpreter paths in /nix/store/6kn7m607y54w74jpgdc3k6qzb1wwv04g-bcal-1.7
checking for references to /build in /nix/store/6kn7m607y54w74jpgdc3k6qzb1wwv04g-bcal-1.7...
/nix/store/6kn7m607y54w74jpgdc3k6qzb1wwv04g-bcal-1.7
```
