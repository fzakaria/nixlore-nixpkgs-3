From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspell3: add valaSupport
Date: Sat, 07 Jul 2018 10:56:59 +0000
Message-ID: <43129.c403207359@nixpkgs.nixlore.dev>
In-Reply-To: <43129@nixpkgs.nixlore.dev>
References: <43129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43129#issuecomment-403207359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43129&attempt_id=2028c7d0-2ead-4094-9ce2-abfa51187891)

Attempted: gtkspell3

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9d3fd5yzax32lizp9fsylq51yafv89hh-gtkspell-3.0.9/lib
patching script interpreter paths in /nix/store/9d3fd5yzax32lizp9fsylq51yafv89hh-gtkspell-3.0.9
checking for references to /build in /nix/store/9d3fd5yzax32lizp9fsylq51yafv89hh-gtkspell-3.0.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/661grfz3bnnkl71bbqqfslpakxdy33rg-gtkspell-3.0.9-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/661grfz3bnnkl71bbqqfslpakxdy33rg-gtkspell-3.0.9-dev/lib
patching script interpreter paths in /nix/store/661grfz3bnnkl71bbqqfslpakxdy33rg-gtkspell-3.0.9-dev
checking for references to /build in /nix/store/661grfz3bnnkl71bbqqfslpakxdy33rg-gtkspell-3.0.9-dev...
/nix/store/9d3fd5yzax32lizp9fsylq51yafv89hh-gtkspell-3.0.9
```
