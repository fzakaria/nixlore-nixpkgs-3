From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: 0.9.0 -> 0.9.1
Date: Fri, 24 Aug 2018 04:28:58 +0000
Message-ID: <45541.c415647725@nixpkgs.nixlore.dev>
In-Reply-To: <45541@nixpkgs.nixlore.dev>
References: <45541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45541#issuecomment-415647725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45541&attempt_id=7924340f-4ad2-4fac-9daf-b2230ca230a3)

Attempted: libsForQt5.qtkeychain

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h7cy2vf5xi3cp6y1bf7xr878zhb6pjyd-qtkeychain-qt5-0.9.1
shrinking /nix/store/h7cy2vf5xi3cp6y1bf7xr878zhb6pjyd-qtkeychain-qt5-0.9.1/lib/libqt5keychain.so.0.9.1
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/h7cy2vf5xi3cp6y1bf7xr878zhb6pjyd-qtkeychain-qt5-0.9.1/lib
patching script interpreter paths in /nix/store/h7cy2vf5xi3cp6y1bf7xr878zhb6pjyd-qtkeychain-qt5-0.9.1
checking for references to /build in /nix/store/h7cy2vf5xi3cp6y1bf7xr878zhb6pjyd-qtkeychain-qt5-0.9.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/h7cy2vf5xi3cp6y1bf7xr878zhb6pjyd-qtkeychain-qt5-0.9.1
```
