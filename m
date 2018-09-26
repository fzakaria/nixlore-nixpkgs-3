From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Wed, 26 Sep 2018 15:46:57 +0000
Message-ID: <46852.c424766074@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-424766074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=c36c8996-3a21-42ad-9163-2105237382f5)

Attempted: sqlite

Partial log (click to expand)
```
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l57c162nnhj5170i5wc7v9iq49pqakkk-sqlite-3.25.2-bin/bin
patching script interpreter paths in /nix/store/l57c162nnhj5170i5wc7v9iq49pqakkk-sqlite-3.25.2-bin
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wvpxvzcx1br7k9ciz50ihnipnl60yxr5-sqlite-3.25.2-dev/lib
patching script interpreter paths in /nix/store/wvpxvzcx1br7k9ciz50ihnipnl60yxr5-sqlite-3.25.2-dev
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3w7fxw55ld6bihmbi79wwqpw2gyv5yn-sqlite-3.25.2/lib
patching script interpreter paths in /nix/store/k3w7fxw55ld6bihmbi79wwqpw2gyv5yn-sqlite-3.25.2
/nix/store/l57c162nnhj5170i5wc7v9iq49pqakkk-sqlite-3.25.2-bin
```
