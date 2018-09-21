From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: 0.4.0 -> 0.4.1
Date: Fri, 21 Sep 2018 17:31:43 +0000
Message-ID: <47140.c423614381@nixpkgs.nixlore.dev>
In-Reply-To: <47140@nixpkgs.nixlore.dev>
References: <47140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47140#issuecomment-423614381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47140&attempt_id=aaae9564-36d5-4b49-ad74-e87fc978bbc2)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g6937p87fdplwqwi4himy1cw533qg8nr-zathura-pdf-mupdf-0.3.3
shrinking /nix/store/g6937p87fdplwqwi4himy1cw533qg8nr-zathura-pdf-mupdf-0.3.3/lib/zathura/libpdf-mupdf.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6937p87fdplwqwi4himy1cw533qg8nr-zathura-pdf-mupdf-0.3.3/lib
patching script interpreter paths in /nix/store/g6937p87fdplwqwi4himy1cw533qg8nr-zathura-pdf-mupdf-0.3.3
checking for references to /build in /nix/store/g6937p87fdplwqwi4himy1cw533qg8nr-zathura-pdf-mupdf-0.3.3...
building '/nix/store/kb7s5yb1sg6pf2l1np8sq5wkxjh87qxz-zathura-with-plugins-0.4.1.drv'...
/nix/store/ndn6ykpdaajnj0grnhnwcdwvchs2lxx8-zathura-with-plugins-0.4.1
```
