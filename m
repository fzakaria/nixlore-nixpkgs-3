From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bleachbit: 1.12 -> 2.0
Date: Thu, 08 Mar 2018 15:42:10 +0000
Message-ID: <36478.c371525812@nixpkgs.nixlore.dev>
In-Reply-To: <36478@nixpkgs.nixlore.dev>
References: <36478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36478#issuecomment-371525812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36478&attempt_id=23a70d5d-8202-432b-a3e3-7b875077f381)

Partial log (click to expand)
```
/tmp/nix-build-bleachbit-2.0.drv-0/bleachbit-2.0
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3wdy7impkb43r97w6hqqmcrncqkh05j1-bleachbit-2.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wdy7impkb43r97w6hqqmcrncqkh05j1-bleachbit-2.0/lib  /nix/store/3wdy7impkb43r97w6hqqmcrncqkh05j1-bleachbit-2.0/bin 
patching script interpreter paths in /nix/store/3wdy7impkb43r97w6hqqmcrncqkh05j1-bleachbit-2.0
checking for references to /tmp/nix-build-bleachbit-2.0.drv-0 in /nix/store/3wdy7impkb43r97w6hqqmcrncqkh05j1-bleachbit-2.0...
wrapping `/nix/store/3wdy7impkb43r97w6hqqmcrncqkh05j1-bleachbit-2.0/bin/bleachbit'...
/nix/store/3wdy7impkb43r97w6hqqmcrncqkh05j1-bleachbit-2.0
```
