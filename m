From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tini: 0.16.1 -> 0.17.0
Date: Fri, 09 Mar 2018 22:48:17 +0000
Message-ID: <36704.c371967483@nixpkgs.nixlore.dev>
In-Reply-To: <36704@nixpkgs.nixlore.dev>
References: <36704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36704#issuecomment-371967483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36704&attempt_id=318d2e41-e38d-438f-8287-4f50092ad2ba)

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/p41wb0fqnvn4bx6jjs7hs98xlrzp8s79-tini-0.17.0/bin/tini
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p41wb0fqnvn4bx6jjs7hs98xlrzp8s79-tini-0.17.0
shrinking /nix/store/p41wb0fqnvn4bx6jjs7hs98xlrzp8s79-tini-0.17.0/bin/tini
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p41wb0fqnvn4bx6jjs7hs98xlrzp8s79-tini-0.17.0/bin 
patching script interpreter paths in /nix/store/p41wb0fqnvn4bx6jjs7hs98xlrzp8s79-tini-0.17.0
checking for references to /tmp/nix-build-tini-0.17.0.drv-0 in /nix/store/p41wb0fqnvn4bx6jjs7hs98xlrzp8s79-tini-0.17.0...
/nix/store/p41wb0fqnvn4bx6jjs7hs98xlrzp8s79-tini-0.17.0
```
