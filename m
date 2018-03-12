From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clingo: fix URL
Date: Mon, 12 Mar 2018 17:10:58 +0000
Message-ID: <36871.c372388313@nixpkgs.nixlore.dev>
In-Reply-To: <36871@nixpkgs.nixlore.dev>
References: <36871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36871#issuecomment-372388313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36871&attempt_id=00a381b5-eed8-4c1f-a218-2d2033a5a92e)

Attempted: clingo

Partial log (click to expand)
```
shrinking /nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2/bin/clingo
shrinking /nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2/bin/gringo
shrinking /nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2/bin/reify
shrinking /nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2/bin/clasp
shrinking /nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2/bin/lpconvert
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2/lib  /nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2/bin
patching script interpreter paths in /nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2
checking for references to /build in /nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2...
/nix/store/7kxhd33j9z85a17j4f86wpn7b5kdpz44-clingo-5.2.2
```
