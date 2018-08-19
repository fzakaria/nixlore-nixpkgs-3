From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180527 -> 20180809
Date: Sun, 19 Aug 2018 21:44:06 +0000
Message-ID: <45194.c414158107@nixpkgs.nixlore.dev>
In-Reply-To: <45194@nixpkgs.nixlore.dev>
References: <45194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45194#issuecomment-414158107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45194&attempt_id=04665ef5-fb76-4113-ab83-263a602c70dd)

Attempted: dwarfdump, flatpak-builder

Partial log (click to expand)
```
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ppqpxab2cf1cik2vp111xvzs7a5xzw8p-flatpak-builder-0.99.3-doc
checking for references to /build in /nix/store/ppqpxab2cf1cik2vp111xvzs7a5xzw8p-flatpak-builder-0.99.3-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/ib00fawjcmz076rylc05sqip9bjjskch-flatpak-builder-0.99.3-man
gzipping man pages under /nix/store/ib00fawjcmz076rylc05sqip9bjjskch-flatpak-builder-0.99.3-man/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ib00fawjcmz076rylc05sqip9bjjskch-flatpak-builder-0.99.3-man
checking for references to /build in /nix/store/ib00fawjcmz076rylc05sqip9bjjskch-flatpak-builder-0.99.3-man...
/nix/store/i11zsn59xdkipb49941xsqlsfp92356a-dwarfdump-20180809
/nix/store/8q41bx1fwzzr4pi3dkjpcwivr4mlsrp6-flatpak-builder-0.99.3
```
