From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-8_x: 8.11.3 -> 8.11.4
Date: Mon, 20 Aug 2018 11:34:40 +0000
Message-ID: <45374.c414285623@nixpkgs.nixlore.dev>
In-Reply-To: <45374@nixpkgs.nixlore.dev>
References: <45374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45374#issuecomment-414285623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45374&attempt_id=36abeee2-6c0f-4dae-962a-fd8e21a7f302)

Attempted: nodejs-8_x

Partial log (click to expand)
```
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fx9skr48428f125mislcjq8xqh8gxyjc-nodejs-8.11.4
shrinking /nix/store/fx9skr48428f125mislcjq8xqh8gxyjc-nodejs-8.11.4/bin/node
gzipping man pages under /nix/store/fx9skr48428f125mislcjq8xqh8gxyjc-nodejs-8.11.4/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx9skr48428f125mislcjq8xqh8gxyjc-nodejs-8.11.4/lib  /nix/store/fx9skr48428f125mislcjq8xqh8gxyjc-nodejs-8.11.4/bin
patching script interpreter paths in /nix/store/fx9skr48428f125mislcjq8xqh8gxyjc-nodejs-8.11.4
checking for references to /build in /nix/store/fx9skr48428f125mislcjq8xqh8gxyjc-nodejs-8.11.4...
/nix/store/fx9skr48428f125mislcjq8xqh8gxyjc-nodejs-8.11.4
```
