From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Sat, 06 Oct 2018 00:23:49 +0000
Message-ID: <47948.c427530963@nixpkgs.nixlore.dev>
In-Reply-To: <47948@nixpkgs.nixlore.dev>
References: <47948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47948#issuecomment-427530963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47948&attempt_id=9d184b59-33bb-4d47-93b9-4fd84f4fc010)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m6y064a987ahqaz3sjin6pl8bkndkgbp-ghostscript-9.25-man
gzipping man pages under /nix/store/m6y064a987ahqaz3sjin6pl8bkndkgbp-ghostscript-9.25-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m6y064a987ahqaz3sjin6pl8bkndkgbp-ghostscript-9.25-man
checking for references to /build in /nix/store/m6y064a987ahqaz3sjin6pl8bkndkgbp-ghostscript-9.25-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/31hzi7dmg5i3yffabikrs37d9sjxwbmg-ghostscript-9.25-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/31hzi7dmg5i3yffabikrs37d9sjxwbmg-ghostscript-9.25-doc
checking for references to /build in /nix/store/31hzi7dmg5i3yffabikrs37d9sjxwbmg-ghostscript-9.25-doc...
/nix/store/kgi8mmk4xc3jlniiqpas7w737vy9wa6m-ghostscript-9.25
```
