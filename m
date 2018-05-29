From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.0.0 -> 10.3.0
Date: Tue, 29 May 2018 12:01:57 +0000
Message-ID: <41172.c392751396@nixpkgs.nixlore.dev>
In-Reply-To: <41172@nixpkgs.nixlore.dev>
References: <41172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41172#issuecomment-392751396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41172&attempt_id=d1fbebcb-fd5c-4d14-ae11-65926e3ad97a)

Attempted: nodejs-10_x

Partial log (click to expand)
```
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lh0rj8wn9g4f7fslndxyc2m6416wx586-nodejs-10.2.1
shrinking /nix/store/lh0rj8wn9g4f7fslndxyc2m6416wx586-nodejs-10.2.1/bin/node
gzipping man pages under /nix/store/lh0rj8wn9g4f7fslndxyc2m6416wx586-nodejs-10.2.1/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lh0rj8wn9g4f7fslndxyc2m6416wx586-nodejs-10.2.1/lib  /nix/store/lh0rj8wn9g4f7fslndxyc2m6416wx586-nodejs-10.2.1/bin
patching script interpreter paths in /nix/store/lh0rj8wn9g4f7fslndxyc2m6416wx586-nodejs-10.2.1
checking for references to /build in /nix/store/lh0rj8wn9g4f7fslndxyc2m6416wx586-nodejs-10.2.1...
/nix/store/lh0rj8wn9g4f7fslndxyc2m6416wx586-nodejs-10.2.1
```
