From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 9.10.1 -> 9.11.1
Date: Tue, 10 Apr 2018 08:17:43 +0000
Message-ID: <38641.c380014947@nixpkgs.nixlore.dev>
In-Reply-To: <38641@nixpkgs.nixlore.dev>
References: <38641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38641#issuecomment-380014947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38641&attempt_id=4d258967-2f6b-48f4-91da-dcb687d35a61)

Attempted: nodejs-9_x

Partial log (click to expand)
```
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ma2z80wsx9lwfw6y47hv4hii6br3ly3h-nodejs-9.11.1
shrinking /nix/store/ma2z80wsx9lwfw6y47hv4hii6br3ly3h-nodejs-9.11.1/bin/node
gzipping man pages under /nix/store/ma2z80wsx9lwfw6y47hv4hii6br3ly3h-nodejs-9.11.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ma2z80wsx9lwfw6y47hv4hii6br3ly3h-nodejs-9.11.1/lib  /nix/store/ma2z80wsx9lwfw6y47hv4hii6br3ly3h-nodejs-9.11.1/bin
patching script interpreter paths in /nix/store/ma2z80wsx9lwfw6y47hv4hii6br3ly3h-nodejs-9.11.1
checking for references to /build in /nix/store/ma2z80wsx9lwfw6y47hv4hii6br3ly3h-nodejs-9.11.1...
/nix/store/ma2z80wsx9lwfw6y47hv4hii6br3ly3h-nodejs-9.11.1
```
