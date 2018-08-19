From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180527 -> 20180809
Date: Sun, 19 Aug 2018 21:06:12 +0000
Message-ID: <45194.c414155897@nixpkgs.nixlore.dev>
In-Reply-To: <45194@nixpkgs.nixlore.dev>
References: <45194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45194#issuecomment-414155897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45194&attempt_id=96050b44-3907-472c-aa3d-3bb5fdd01889)

Attempted: dwarfdump, flatpak-builder

Partial log (click to expand)
```
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0a56pnrqpzhkkybs2yrsps6kvl7rdsa1-flatpak-builder-0.99.3-doc
checking for references to /build in /nix/store/0a56pnrqpzhkkybs2yrsps6kvl7rdsa1-flatpak-builder-0.99.3-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/131if842aj35a1g6hg3kf11s19vmf5y2-flatpak-builder-0.99.3-man
gzipping man pages under /nix/store/131if842aj35a1g6hg3kf11s19vmf5y2-flatpak-builder-0.99.3-man/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/131if842aj35a1g6hg3kf11s19vmf5y2-flatpak-builder-0.99.3-man
checking for references to /build in /nix/store/131if842aj35a1g6hg3kf11s19vmf5y2-flatpak-builder-0.99.3-man...
/nix/store/313ykc4ay78sw4k6kfc1pjfamxsgdh79-dwarfdump-20180809
/nix/store/0jcgcryjh5krd48hrj1nizhi73x58h3x-flatpak-builder-0.99.3
```
