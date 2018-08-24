From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder: 0.99.3 -> 1.0.0
Date: Fri, 24 Aug 2018 17:32:18 +0000
Message-ID: <45593.c415828219@nixpkgs.nixlore.dev>
In-Reply-To: <45593@nixpkgs.nixlore.dev>
References: <45593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45593#issuecomment-415828219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45593&attempt_id=d28a7a7c-d658-41d2-a9b8-22ae22eb5df9)

Attempted: flatpak-builder

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cx9c8p9jkbkncjzwc6if91knjmiwgj70-flatpak-builder-1.0.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cx9c8p9jkbkncjzwc6if91knjmiwgj70-flatpak-builder-1.0.0-doc
checking for references to /build in /nix/store/cx9c8p9jkbkncjzwc6if91knjmiwgj70-flatpak-builder-1.0.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/6wi2q883a7asw8zsabslc5k7cd8ff82a-flatpak-builder-1.0.0-man
gzipping man pages under /nix/store/6wi2q883a7asw8zsabslc5k7cd8ff82a-flatpak-builder-1.0.0-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6wi2q883a7asw8zsabslc5k7cd8ff82a-flatpak-builder-1.0.0-man
checking for references to /build in /nix/store/6wi2q883a7asw8zsabslc5k7cd8ff82a-flatpak-builder-1.0.0-man...
/nix/store/xlkj0c0l2c9gfy37ajhda0fk31ssfva0-flatpak-builder-1.0.0
```
