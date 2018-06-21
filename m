From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.4.1 -> 10.5.0
Date: Thu, 21 Jun 2018 13:17:03 +0000
Message-ID: <42328.c399100000@nixpkgs.nixlore.dev>
In-Reply-To: <42328@nixpkgs.nixlore.dev>
References: <42328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42328#issuecomment-399100000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42328&attempt_id=e315ee90-0f0d-43d6-8bb2-420a6c910d68)

Attempted: nodejs-10_x

Partial log (click to expand)
```
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dda01vv21ma0zvkkk2rw3hfrkwfc53i8-nodejs-10.5.0
shrinking /nix/store/dda01vv21ma0zvkkk2rw3hfrkwfc53i8-nodejs-10.5.0/bin/node
gzipping man pages under /nix/store/dda01vv21ma0zvkkk2rw3hfrkwfc53i8-nodejs-10.5.0/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dda01vv21ma0zvkkk2rw3hfrkwfc53i8-nodejs-10.5.0/lib  /nix/store/dda01vv21ma0zvkkk2rw3hfrkwfc53i8-nodejs-10.5.0/bin
patching script interpreter paths in /nix/store/dda01vv21ma0zvkkk2rw3hfrkwfc53i8-nodejs-10.5.0
checking for references to /build in /nix/store/dda01vv21ma0zvkkk2rw3hfrkwfc53i8-nodejs-10.5.0...
/nix/store/dda01vv21ma0zvkkk2rw3hfrkwfc53i8-nodejs-10.5.0
```
