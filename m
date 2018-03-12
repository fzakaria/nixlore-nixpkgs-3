From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtkeychain: 0.7.0 -> 0.8.0, fix darwin build
Date: Mon, 12 Mar 2018 18:32:04 +0000
Message-ID: <36834.c372416706@nixpkgs.nixlore.dev>
In-Reply-To: <36834@nixpkgs.nixlore.dev>
References: <36834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36834#issuecomment-372416706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36834&attempt_id=268eba66-53bf-4075-bc89-b4e1f296ade9)

Attempted: qtkeychain

Partial log (click to expand)
```
-- Installing: /nix/store/74s85wvfh1602zzva3q54gwsb3733pf7-qtkeychain-qt4-0.8.0/lib/cmake/QtKeychain/QtKeychainConfigVersion.cmake
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/74s85wvfh1602zzva3q54gwsb3733pf7-qtkeychain-qt4-0.8.0
shrinking /nix/store/74s85wvfh1602zzva3q54gwsb3733pf7-qtkeychain-qt4-0.8.0/lib/libqtkeychain.so.0.7.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/74s85wvfh1602zzva3q54gwsb3733pf7-qtkeychain-qt4-0.8.0/lib
patching script interpreter paths in /nix/store/74s85wvfh1602zzva3q54gwsb3733pf7-qtkeychain-qt4-0.8.0
checking for references to /build in /nix/store/74s85wvfh1602zzva3q54gwsb3733pf7-qtkeychain-qt4-0.8.0...
/nix/store/74s85wvfh1602zzva3q54gwsb3733pf7-qtkeychain-qt4-0.8.0
```
