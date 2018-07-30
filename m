From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler_utils: 0.66.0 -> 0.67.0
Date: Mon, 30 Jul 2018 21:29:50 +0000
Message-ID: <43915.c409017836@nixpkgs.nixlore.dev>
In-Reply-To: <43915@nixpkgs.nixlore.dev>
References: <43915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43915#issuecomment-409017836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43915&attempt_id=7f444b19-188a-4ac3-af33-b30ff896f341)

Attempted: poppler_utils

Partial log (click to expand)
```
Patching '/nix/store/1v789lj75likngwa8hqfm4k3jlhiyifb-poppler-utils-0.67.0-dev/lib/pkgconfig/poppler-glib.pc' includedir to output /nix/store/1v789lj75likngwa8hqfm4k3jlhiyifb-poppler-utils-0.67.0-dev
Patching '/nix/store/1v789lj75likngwa8hqfm4k3jlhiyifb-poppler-utils-0.67.0-dev/lib/pkgconfig/poppler-splash.pc' includedir to output /nix/store/1v789lj75likngwa8hqfm4k3jlhiyifb-poppler-utils-0.67.0-dev
Patching '/nix/store/1v789lj75likngwa8hqfm4k3jlhiyifb-poppler-utils-0.67.0-dev/lib/pkgconfig/poppler.pc' includedir to output /nix/store/1v789lj75likngwa8hqfm4k3jlhiyifb-poppler-utils-0.67.0-dev
gzipping man pages under /nix/store/891pzf2vdvr9xg0c0l3zj3n2hhiwmd4w-poppler-utils-0.67.0/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/891pzf2vdvr9xg0c0l3zj3n2hhiwmd4w-poppler-utils-0.67.0/lib  /nix/store/891pzf2vdvr9xg0c0l3zj3n2hhiwmd4w-poppler-utils-0.67.0/bin
patching script interpreter paths in /nix/store/891pzf2vdvr9xg0c0l3zj3n2hhiwmd4w-poppler-utils-0.67.0
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1v789lj75likngwa8hqfm4k3jlhiyifb-poppler-utils-0.67.0-dev/lib
patching script interpreter paths in /nix/store/1v789lj75likngwa8hqfm4k3jlhiyifb-poppler-utils-0.67.0-dev
```
