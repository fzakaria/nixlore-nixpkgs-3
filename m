From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.0.0 -> 10.3.0
Date: Wed, 30 May 2018 02:41:57 +0000
Message-ID: <41172.c393012337@nixpkgs.nixlore.dev>
In-Reply-To: <41172@nixpkgs.nixlore.dev>
References: <41172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41172#issuecomment-393012337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41172&attempt_id=e842650d-2b13-4e71-8041-4e7428870eaa)

Attempted: nodejs-10_x

Partial log (click to expand)
```
│ sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config │
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fvrl5xyn1mirbr3vm49vsl2vghrihrjx-nodejs-10.3.0
shrinking /nix/store/fvrl5xyn1mirbr3vm49vsl2vghrihrjx-nodejs-10.3.0/bin/node
gzipping man pages under /nix/store/fvrl5xyn1mirbr3vm49vsl2vghrihrjx-nodejs-10.3.0/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fvrl5xyn1mirbr3vm49vsl2vghrihrjx-nodejs-10.3.0/lib  /nix/store/fvrl5xyn1mirbr3vm49vsl2vghrihrjx-nodejs-10.3.0/bin
patching script interpreter paths in /nix/store/fvrl5xyn1mirbr3vm49vsl2vghrihrjx-nodejs-10.3.0
checking for references to /build in /nix/store/fvrl5xyn1mirbr3vm49vsl2vghrihrjx-nodejs-10.3.0...
```
