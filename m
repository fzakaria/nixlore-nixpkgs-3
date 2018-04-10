From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 9.10.1 -> 9.11.1
Date: Tue, 10 Apr 2018 08:14:22 +0000
Message-ID: <38641.c380014078@nixpkgs.nixlore.dev>
In-Reply-To: <38641@nixpkgs.nixlore.dev>
References: <38641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38641#issuecomment-380014078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38641&attempt_id=5a5c8589-d85f-4f4d-84fe-7dcc9d6e0d7b)

Attempted: nodejs-9_x

Partial log (click to expand)
```
│ sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config │
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yh1smd8vzrc80haiv8ck5v9aj12jgn2s-nodejs-9.11.1
shrinking /nix/store/yh1smd8vzrc80haiv8ck5v9aj12jgn2s-nodejs-9.11.1/bin/node
gzipping man pages under /nix/store/yh1smd8vzrc80haiv8ck5v9aj12jgn2s-nodejs-9.11.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yh1smd8vzrc80haiv8ck5v9aj12jgn2s-nodejs-9.11.1/lib  /nix/store/yh1smd8vzrc80haiv8ck5v9aj12jgn2s-nodejs-9.11.1/bin
patching script interpreter paths in /nix/store/yh1smd8vzrc80haiv8ck5v9aj12jgn2s-nodejs-9.11.1
checking for references to /build in /nix/store/yh1smd8vzrc80haiv8ck5v9aj12jgn2s-nodejs-9.11.1...
```
