From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtkeychain: Fixes Qt4 build.
Date: Wed, 05 Sep 2018 03:56:03 +0000
Message-ID: <46085.c418591588@nixpkgs.nixlore.dev>
In-Reply-To: <46085@nixpkgs.nixlore.dev>
References: <46085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46085#issuecomment-418591588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46085&attempt_id=902f7fb9-ce31-40c0-91df-d6078efd7562)

Attempted: qtkeychain

Partial log (click to expand)
```
-- Installing: /nix/store/1g4gskj4i4sk6qcg240ph1g2yf6c0kvw-qtkeychain-qt4-0.9.1/lib/cmake/QtKeychain/QtKeychainConfigVersion.cmake
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1g4gskj4i4sk6qcg240ph1g2yf6c0kvw-qtkeychain-qt4-0.9.1
shrinking /nix/store/1g4gskj4i4sk6qcg240ph1g2yf6c0kvw-qtkeychain-qt4-0.9.1/lib/libqtkeychain.so.0.9.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1g4gskj4i4sk6qcg240ph1g2yf6c0kvw-qtkeychain-qt4-0.9.1/lib
patching script interpreter paths in /nix/store/1g4gskj4i4sk6qcg240ph1g2yf6c0kvw-qtkeychain-qt4-0.9.1
checking for references to /build in /nix/store/1g4gskj4i4sk6qcg240ph1g2yf6c0kvw-qtkeychain-qt4-0.9.1...
/nix/store/1g4gskj4i4sk6qcg240ph1g2yf6c0kvw-qtkeychain-qt4-0.9.1
```
