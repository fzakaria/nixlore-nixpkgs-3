From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: 0.9.0 -> 0.9.1
Date: Fri, 24 Aug 2018 04:29:30 +0000
Message-ID: <45541.c415647785@nixpkgs.nixlore.dev>
In-Reply-To: <45541@nixpkgs.nixlore.dev>
References: <45541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45541#issuecomment-415647785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45541&attempt_id=1b8b83f2-a710-47f5-be6c-4f85b085a5a3)

Attempted: libsForQt5.qtkeychain

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0dm0f68zv669d4smi8vvs63zj2r08ay3-qtkeychain-qt5-0.9.1
shrinking /nix/store/0dm0f68zv669d4smi8vvs63zj2r08ay3-qtkeychain-qt5-0.9.1/lib/libqt5keychain.so.0.9.1
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/0dm0f68zv669d4smi8vvs63zj2r08ay3-qtkeychain-qt5-0.9.1/lib
patching script interpreter paths in /nix/store/0dm0f68zv669d4smi8vvs63zj2r08ay3-qtkeychain-qt5-0.9.1
checking for references to /build in /nix/store/0dm0f68zv669d4smi8vvs63zj2r08ay3-qtkeychain-qt5-0.9.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/0dm0f68zv669d4smi8vvs63zj2r08ay3-qtkeychain-qt5-0.9.1
```
