From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-hs: fix build
Date: Sat, 25 Aug 2018 21:09:54 +0000
Message-ID: <45633.c415996748@nixpkgs.nixlore.dev>
In-Reply-To: <45633@nixpkgs.nixlore.dev>
References: <45633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45633#issuecomment-415996748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45633&attempt_id=121516ce-24a6-4bf8-8143-ab0c25cadafe)

Attempted: haskellPackages.hunspell-hs

Partial log (click to expand)
```
dist/doc/html/hunspell-hs/hunspell-hs.txt
installing
Installing library in /nix/store/kx08674pksd7p7r1wl7ngq5h4vfs5vbc-hunspell-hs-0.1.0.0/lib/ghc-8.4.3/hunspell-hs-0.1.0.0
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kx08674pksd7p7r1wl7ngq5h4vfs5vbc-hunspell-hs-0.1.0.0/lib
patching script interpreter paths in /nix/store/kx08674pksd7p7r1wl7ngq5h4vfs5vbc-hunspell-hs-0.1.0.0
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7gaqmbcw2073hlrs6kcc8im5cirdll51-hunspell-hs-0.1.0.0-doc
/nix/store/kx08674pksd7p7r1wl7ngq5h4vfs5vbc-hunspell-hs-0.1.0.0
```
