From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: 3.3.2 -> 3.3.3
Date: Fri, 24 Aug 2018 07:00:56 +0000
Message-ID: <45551.c415670525@nixpkgs.nixlore.dev>
In-Reply-To: <45551@nixpkgs.nixlore.dev>
References: <45551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45551#issuecomment-415670525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45551&attempt_id=5d74f3cb-b59d-4927-a444-d18e6410abf7)

Attempted: opensubdiv

Partial log (click to expand)
```
shrinking /nix/store/876rb16cnj80lz6qqxsgsih3m781qs29-opensubdiv-3.3.3/lib/libosdCPU.so.3.3.3
shrinking /nix/store/876rb16cnj80lz6qqxsgsih3m781qs29-opensubdiv-3.3.3/bin/stringify
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/876rb16cnj80lz6qqxsgsih3m781qs29-opensubdiv-3.3.3/lib  /nix/store/876rb16cnj80lz6qqxsgsih3m781qs29-opensubdiv-3.3.3/bin
patching script interpreter paths in /nix/store/876rb16cnj80lz6qqxsgsih3m781qs29-opensubdiv-3.3.3
checking for references to /build in /nix/store/876rb16cnj80lz6qqxsgsih3m781qs29-opensubdiv-3.3.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/ic7i0z7ii29rbfa9w9zs8ffligkc6ihr-opensubdiv-3.3.3-dev
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ic7i0z7ii29rbfa9w9zs8ffligkc6ihr-opensubdiv-3.3.3-dev
checking for references to /build in /nix/store/ic7i0z7ii29rbfa9w9zs8ffligkc6ihr-opensubdiv-3.3.3-dev...
```
