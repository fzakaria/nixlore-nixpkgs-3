From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrk: 4.0.2 -> 4.1.0
Date: Wed, 28 Feb 2018 05:14:10 +0000
Message-ID: <36093.c369124077@nixpkgs.nixlore.dev>
In-Reply-To: <36093@nixpkgs.nixlore.dev>
References: <36093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36093#issuecomment-369124077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36093&attempt_id=27f88121-0135-4b0e-9cae-761490ace9a9)

Partial log (click to expand)
```
CC src/http_parser.c
LUAJIT src/wrk.lua
LINK wrk
ld: warning: directory not found for option '-Lobj/lib'
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gw9r5jhrgawa98ibmgcli93n0r67d6hj-wrk-4.1.0/bin
patching script interpreter paths in /nix/store/gw9r5jhrgawa98ibmgcli93n0r67d6hj-wrk-4.1.0
/nix/store/gw9r5jhrgawa98ibmgcli93n0r67d6hj-wrk-4.1.0
```
