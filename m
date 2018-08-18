From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: add x11Support for darwin
Date: Sat, 18 Aug 2018 20:17:43 +0000
Message-ID: <44630.c414083826@nixpkgs.nixlore.dev>
In-Reply-To: <44630@nixpkgs.nixlore.dev>
References: <44630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44630#issuecomment-414083826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44630&attempt_id=ae7b980c-e264-46d2-8536-7ee5339156b9)

Attempted: at-spi2-atk, at-spi2-core, gtk3

Partial log (click to expand)
```
/nix/store/v47zh8gbznydn527i220j89sh87ldr0p-gtk+3-3.22.30/lib/libgailutil-3.0.dylib: fixing dylib
/nix/store/v47zh8gbznydn527i220j89sh87ldr0p-gtk+3-3.22.30/lib/libgdk-3.0.dylib: fixing dylib
/nix/store/v47zh8gbznydn527i220j89sh87ldr0p-gtk+3-3.22.30/lib/libgtk-3.0.dylib: fixing dylib
/nix/store/v47zh8gbznydn527i220j89sh87ldr0p-gtk+3-3.22.30/lib/libgailutil-3.0.dylib: fixing dylib
/nix/store/v47zh8gbznydn527i220j89sh87ldr0p-gtk+3-3.22.30/lib/libgdk-3.0.dylib: fixing dylib
/nix/store/v47zh8gbznydn527i220j89sh87ldr0p-gtk+3-3.22.30/lib/libgtk-3.0.dylib: fixing dylib
gzipping man pages under /nix/store/hn5wz8n55c56m0kicd89lrmcrx1qmk42-gtk+3-3.22.30-dev/share/man/
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hn5wz8n55c56m0kicd89lrmcrx1qmk42-gtk+3-3.22.30-dev/lib  /nix/store/hn5wz8n55c56m0kicd89lrmcrx1qmk42-gtk+3-3.22.30-dev/bin
patching script interpreter paths in /nix/store/hn5wz8n55c56m0kicd89lrmcrx1qmk42-gtk+3-3.22.30-dev
```
