From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtkeychain: 0.7.0 -> 0.8.0, fix darwin build
Date: Mon, 12 Mar 2018 18:08:03 +0000
Message-ID: <36834.c372408758@nixpkgs.nixlore.dev>
In-Reply-To: <36834@nixpkgs.nixlore.dev>
References: <36834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36834#issuecomment-372408758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36834&attempt_id=9f886f9a-da9f-4039-901b-859c80837532)

Attempted: qtkeychain

Partial log (click to expand)
```
-- Installing: /nix/store/02dbxv3kidyd97zvx4lyjw17irky4vjf-qtkeychain-qt4-0.8.0/lib/cmake/QtKeychain/QtKeychainConfigVersion.cmake
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/02dbxv3kidyd97zvx4lyjw17irky4vjf-qtkeychain-qt4-0.8.0/lib
patching script interpreter paths in /nix/store/02dbxv3kidyd97zvx4lyjw17irky4vjf-qtkeychain-qt4-0.8.0
/nix/store/02dbxv3kidyd97zvx4lyjw17irky4vjf-qtkeychain-qt4-0.8.0/lib/libqtkeychain.0.7.0.dylib: fixing dylib
/nix/store/02dbxv3kidyd97zvx4lyjw17irky4vjf-qtkeychain-qt4-0.8.0/lib/libqtkeychain.0.7.0.dylib: fixing dylib
/nix/store/02dbxv3kidyd97zvx4lyjw17irky4vjf-qtkeychain-qt4-0.8.0/lib/libqtkeychain.0.7.0.dylib: fixing dylib
/nix/store/02dbxv3kidyd97zvx4lyjw17irky4vjf-qtkeychain-qt4-0.8.0
```
