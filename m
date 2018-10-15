From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport 18.09: haskellPackages.cryptonite: fix for aarch64 and re-enable tests
Date: Mon, 15 Oct 2018 22:01:22 +0000
Message-ID: <48486.c430029779@nixpkgs.nixlore.dev>
In-Reply-To: <48486@nixpkgs.nixlore.dev>
References: <48486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48486#issuecomment-430029779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48486&attempt_id=af02d5fa-d21a-4b81-8547-9e88f7c6999f)

Attempted: haskellPackages.cryptonite

Partial log (click to expand)
```
Preprocessing test suite 'test-cryptonite' for cryptonite-0.25..
installing
Installing library in /nix/store/n48pgxfava049s88d258kcmnd1cpvwzk-cryptonite-0.25/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/cryptonite-0.25-Djld4dYfcfX6QsXRsmIscF
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n48pgxfava049s88d258kcmnd1cpvwzk-cryptonite-0.25/lib
patching script interpreter paths in /nix/store/n48pgxfava049s88d258kcmnd1cpvwzk-cryptonite-0.25
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/46lb8wvpmxa4ayqqa1k8c4jni5bi6x1l-cryptonite-0.25-doc
/nix/store/n48pgxfava049s88d258kcmnd1cpvwzk-cryptonite-0.25
```
