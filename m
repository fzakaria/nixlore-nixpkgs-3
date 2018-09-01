From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: add patch to whitelist elementary's agent
Date: Sat, 01 Sep 2018 10:24:28 +0000
Message-ID: <45872.c417848907@nixpkgs.nixlore.dev>
In-Reply-To: <45872@nixpkgs.nixlore.dev>
References: <45872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45872#issuecomment-417848907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45872&attempt_id=dee6b44f-1ee5-4785-9a88-407a7b98d02c)

Attempted: geoclue2

Partial log (click to expand)
```
Wrapping program /nix/store/244wvq4f4vb212z3w2mqzf2bdkch4ir5-geoclue-2.4.12/libexec/geoclue-2.0/demos/where-am-i
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/244wvq4f4vb212z3w2mqzf2bdkch4ir5-geoclue-2.4.12/lib  /nix/store/244wvq4f4vb212z3w2mqzf2bdkch4ir5-geoclue-2.4.12/libexec
patching script interpreter paths in /nix/store/244wvq4f4vb212z3w2mqzf2bdkch4ir5-geoclue-2.4.12
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z872c6y9p6g14kxdi5yl41i1k7bf586l-geoclue-2.4.12-dev/lib
patching script interpreter paths in /nix/store/z872c6y9p6g14kxdi5yl41i1k7bf586l-geoclue-2.4.12-dev
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/v6khzm219dkcs0nj8wi1gd9lr7a16agy-geoclue-2.4.12-devdoc
/nix/store/244wvq4f4vb212z3w2mqzf2bdkch4ir5-geoclue-2.4.12
```
