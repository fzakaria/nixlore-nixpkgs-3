From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Wed, 18 Jul 2018 18:46:44 +0000
Message-ID: <43754.c406035185@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-406035185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=baa33a31-594e-4804-88c4-f9f913f7cea5)

Attempted: lensfun

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g87hfflqxrmqmyl3rx5rlfsgxsi5xv3s-lensfun-0.3.95
shrinking /nix/store/g87hfflqxrmqmyl3rx5rlfsgxsi5xv3s-lensfun-0.3.95/lib/liblensfun.so.0.3.95
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g87hfflqxrmqmyl3rx5rlfsgxsi5xv3s-lensfun-0.3.95/lib  /nix/store/g87hfflqxrmqmyl3rx5rlfsgxsi5xv3s-lensfun-0.3.95/bin
patching script interpreter paths in /nix/store/g87hfflqxrmqmyl3rx5rlfsgxsi5xv3s-lensfun-0.3.95
/nix/store/g87hfflqxrmqmyl3rx5rlfsgxsi5xv3s-lensfun-0.3.95/bin/g-lensfun-update-data: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/g87hfflqxrmqmyl3rx5rlfsgxsi5xv3s-lensfun-0.3.95...
/nix/store/g87hfflqxrmqmyl3rx5rlfsgxsi5xv3s-lensfun-0.3.95
```
