From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Tue, 18 Sep 2018 17:40:54 +0000
Message-ID: <46844.c422483637@nixpkgs.nixlore.dev>
In-Reply-To: <46844@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#issuecomment-422483637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46844&attempt_id=533dea54-ac8d-49af-8d64-71e24727cea9)

Attempted: gImageReader

Partial log (click to expand)
```
-- Installing: /nix/store/ck4pm1qsmm4qpgq1nl0r430xq6n2s4wy-gImageReader-3.2.99/share/doc/gimagereader/manual.html
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ck4pm1qsmm4qpgq1nl0r430xq6n2s4wy-gImageReader-3.2.99
shrinking /nix/store/ck4pm1qsmm4qpgq1nl0r430xq6n2s4wy-gImageReader-3.2.99/bin/gimagereader-gtk
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ck4pm1qsmm4qpgq1nl0r430xq6n2s4wy-gImageReader-3.2.99/bin
patching script interpreter paths in /nix/store/ck4pm1qsmm4qpgq1nl0r430xq6n2s4wy-gImageReader-3.2.99
checking for references to /build in /nix/store/ck4pm1qsmm4qpgq1nl0r430xq6n2s4wy-gImageReader-3.2.99...
/nix/store/ck4pm1qsmm4qpgq1nl0r430xq6n2s4wy-gImageReader-3.2.99
```
