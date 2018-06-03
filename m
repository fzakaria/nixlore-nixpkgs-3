From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.10.0 -> 0.10.2
Date: Sun, 03 Jun 2018 08:33:12 +0000
Message-ID: <41406.c394146270@nixpkgs.nixlore.dev>
In-Reply-To: <41406@nixpkgs.nixlore.dev>
References: <41406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41406#issuecomment-394146270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41406&attempt_id=daa56bd3-cea8-4a77-afc8-4f022c02d938)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2/lib/prosody/util/signal.so
shrinking /nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2/lib/prosody/util/table.so
gzipping man pages under /nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2/lib  /nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2/bin
patching script interpreter paths in /nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2
/nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/6c759348ldbvi0hgvrskyr9pcwvz6zwx-lua-5.2.3/bin/lua"
/nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/6c759348ldbvi0hgvrskyr9pcwvz6zwx-lua-5.2.3/bin/lua"
checking for references to /build in /nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2...
/nix/store/1aj10mx6dp0f9z8s44xfdjqc6dngmm4z-prosody-0.10.2
```
