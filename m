From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shell-conduit: fix build
Date: Sun, 25 Mar 2018 15:09:21 +0000
Message-ID: <37766.c375977500@nixpkgs.nixlore.dev>
In-Reply-To: <37766@nixpkgs.nixlore.dev>
References: <37766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37766#issuecomment-375977500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37766&attempt_id=6039de71-7b7d-486b-b01a-6ffbe3a4cdc7)

Attempted: haskellPackages.shell-conduit

Partial log (click to expand)
```
shrinking /nix/store/d5a51sx8byck6xgb2vznrga3j1pwsnaa-shell-conduit-4.6.1/lib/ghc-8.2.2/x86_64-linux-ghc-8.2.2/libHSshell-conduit-4.6.1-HSSsESeFmbGLWwFG9VC6eh-ghc8.2.2.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d5a51sx8byck6xgb2vznrga3j1pwsnaa-shell-conduit-4.6.1/lib
patching script interpreter paths in /nix/store/d5a51sx8byck6xgb2vznrga3j1pwsnaa-shell-conduit-4.6.1
checking for references to /build in /nix/store/d5a51sx8byck6xgb2vznrga3j1pwsnaa-shell-conduit-4.6.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/hjp4cwwydpnv5i87jw9jrwwm6jwfym3w-shell-conduit-4.6.1-doc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hjp4cwwydpnv5i87jw9jrwwm6jwfym3w-shell-conduit-4.6.1-doc
checking for references to /build in /nix/store/hjp4cwwydpnv5i87jw9jrwwm6jwfym3w-shell-conduit-4.6.1-doc...
```
