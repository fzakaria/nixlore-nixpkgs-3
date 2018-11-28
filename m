From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: adapt postInstall hook to embedded-data-files build
Date: Wed, 28 Nov 2018 13:47:45 +0000
Message-ID: <51177.c442452295@nixpkgs.nixlore.dev>
In-Reply-To: <51177@nixpkgs.nixlore.dev>
References: <51177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51177#issuecomment-442452295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51177&attempt_id=e76bca3a-3aaa-40d7-b47a-021223273a43)

Attempted: pandoc

Partial log (click to expand)
```
/nix/store/mb3cd5n044nixqshwcbw9687alpfzyk7-pandoc-2.2.1/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHSpandoc-2.2.1-INsnymoXdw77uoRJUlVeiC-ghc8.4.4.dylib: fixing dylib
/nix/store/mb3cd5n044nixqshwcbw9687alpfzyk7-pandoc-2.2.1/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHSpandoc-2.2.1-INsnymoXdw77uoRJUlVeiC-ghc8.4.4.dylib: fixing dylib
/nix/store/mb3cd5n044nixqshwcbw9687alpfzyk7-pandoc-2.2.1/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHSpandoc-2.2.1-INsnymoXdw77uoRJUlVeiC-ghc8.4.4.dylib: fixing dylib
/nix/store/mb3cd5n044nixqshwcbw9687alpfzyk7-pandoc-2.2.1/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHSpandoc-2.2.1-INsnymoXdw77uoRJUlVeiC-ghc8.4.4.dylib: fixing dylib
/nix/store/mb3cd5n044nixqshwcbw9687alpfzyk7-pandoc-2.2.1/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHSpandoc-2.2.1-INsnymoXdw77uoRJUlVeiC-ghc8.4.4.dylib: fixing dylib
/nix/store/mb3cd5n044nixqshwcbw9687alpfzyk7-pandoc-2.2.1/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHSpandoc-2.2.1-INsnymoXdw77uoRJUlVeiC-ghc8.4.4.dylib: fixing dylib
/nix/store/mb3cd5n044nixqshwcbw9687alpfzyk7-pandoc-2.2.1/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHSpandoc-2.2.1-INsnymoXdw77uoRJUlVeiC-ghc8.4.4.dylib: fixing dylib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/j2mxxhn5wl2p0mrdzka1fb5xcm2l1l3r-pandoc-2.2.1-data
/nix/store/mb3cd5n044nixqshwcbw9687alpfzyk7-pandoc-2.2.1
```
