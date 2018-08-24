From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s4cmd: 2.0.1 -> 2.1.0
Date: Fri, 24 Aug 2018 03:05:45 +0000
Message-ID: <45536.c415637271@nixpkgs.nixlore.dev>
In-Reply-To: <45536@nixpkgs.nixlore.dev>
References: <45536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45536#issuecomment-415637271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45536&attempt_id=f27122c9-14c7-4bbe-8851-1102749b8502)

Attempted: s4cmd

Partial log (click to expand)
```
Successfully installed s4cmd-2.1.0
/build/s4cmd-2.1.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bd4fqfhiicmpij9lj5hlslxj24z2hqaq-s4cmd-2.1.0
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/bd4fqfhiicmpij9lj5hlslxj24z2hqaq-s4cmd-2.1.0/lib  /nix/store/bd4fqfhiicmpij9lj5hlslxj24z2hqaq-s4cmd-2.1.0/bin
patching script interpreter paths in /nix/store/bd4fqfhiicmpij9lj5hlslxj24z2hqaq-s4cmd-2.1.0
checking for references to /build in /nix/store/bd4fqfhiicmpij9lj5hlslxj24z2hqaq-s4cmd-2.1.0...
wrapping `/nix/store/bd4fqfhiicmpij9lj5hlslxj24z2hqaq-s4cmd-2.1.0/bin/s4cmd.py'...
/nix/store/bd4fqfhiicmpij9lj5hlslxj24z2hqaq-s4cmd-2.1.0
```
