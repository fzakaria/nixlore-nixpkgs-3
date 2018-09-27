From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport 18.09: ocamlPackages.cohttp: 1.0.2 -> 1.1.1
Date: Thu, 27 Sep 2018 17:13:52 +0000
Message-ID: <47311.c425171806@nixpkgs.nixlore.dev>
In-Reply-To: <47311@nixpkgs.nixlore.dev>
References: <47311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47311#issuecomment-425171806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47311&attempt_id=6a2a75ca-623b-4446-87e1-c508220ac776)

Attempted: ocamlPackages.git-unix

Partial log (click to expand)
```
moving /nix/store/yi80spxm6khfm76w8l7xi7ab3l1hifyw-ocaml4.06.1-tls-0.9.0/doc to /nix/store/yi80spxm6khfm76w8l7xi7ab3l1hifyw-ocaml4.06.1-tls-0.9.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/yi80spxm6khfm76w8l7xi7ab3l1hifyw-ocaml4.06.1-tls-0.9.0
shrinking /nix/store/yi80spxm6khfm76w8l7xi7ab3l1hifyw-ocaml4.06.1-tls-0.9.0/lib/ocaml/4.06.1/site-lib/tls/tls-lwt.cmxs
shrinking /nix/store/yi80spxm6khfm76w8l7xi7ab3l1hifyw-ocaml4.06.1-tls-0.9.0/lib/ocaml/4.06.1/site-lib/tls/tls.cmxs
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yi80spxm6khfm76w8l7xi7ab3l1hifyw-ocaml4.06.1-tls-0.9.0/lib
patching script interpreter paths in /nix/store/yi80spxm6khfm76w8l7xi7ab3l1hifyw-ocaml4.06.1-tls-0.9.0
checking for references to /build in /nix/store/yi80spxm6khfm76w8l7xi7ab3l1hifyw-ocaml4.06.1-tls-0.9.0...
cannot build derivation '/nix/store/jhnvxbh1yl0gzffmgya6kb2kvbf8k4b6-ocaml4.06.1-git-unix-1.11.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/jhnvxbh1yl0gzffmgya6kb2kvbf8k4b6-ocaml4.06.1-git-unix-1.11.5.drv' failed
```
