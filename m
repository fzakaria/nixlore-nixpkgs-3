From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass-keepassrpc: v1.7.3 -> v.1.8.0
Date: Sat, 10 Nov 2018 14:49:07 +0000
Message-ID: <50072.c437588959@nixpkgs.nixlore.dev>
In-Reply-To: <50072@nixpkgs.nixlore.dev>
References: <50072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50072#issuecomment-437588959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50072&attempt_id=5bcf0fdd-cbbb-4453-adc8-b312873f5859)

Attempted: keepass-keepassrpc

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kzpp3ax6dbx8anlmj765xm1bffxkr0yc-keepassrpc-1.8.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kzpp3ax6dbx8anlmj765xm1bffxkr0yc-keepassrpc-1.8.0/lib
patching script interpreter paths in /nix/store/kzpp3ax6dbx8anlmj765xm1bffxkr0yc-keepassrpc-1.8.0
checking for references to /build in /nix/store/kzpp3ax6dbx8anlmj765xm1bffxkr0yc-keepassrpc-1.8.0...
building '/nix/store/2w1cbk7gqrn5vm6zr8z000h1jsv7qyig-keepassrpc-1.8.0.drv'...
created 62 symlinks in user environment
/nix/store/m3yd47dh182y4bnf58mbacbyfglpyd08-keepassrpc-1.8.0
```
