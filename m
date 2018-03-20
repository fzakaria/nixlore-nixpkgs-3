From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kpmcore: 3.0.3 -> 3.3.0
Date: Tue, 20 Mar 2018 16:27:59 +0000
Message-ID: <37458.c374663713@nixpkgs.nixlore.dev>
In-Reply-To: <37458@nixpkgs.nixlore.dev>
References: <37458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37458#issuecomment-374663713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37458&attempt_id=2476a602-618b-4601-97c0-1eb97e958a18)

Attempted: libsForQt5.kpmcore

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1la9jl8aa94sn5vxg77pdrf76ljj6llc-kpmcore-3.3.0
shrinking /nix/store/1la9jl8aa94sn5vxg77pdrf76ljj6llc-kpmcore-3.3.0/lib/qt-5.10/plugins/libpmdummybackendplugin.so
shrinking /nix/store/1la9jl8aa94sn5vxg77pdrf76ljj6llc-kpmcore-3.3.0/lib/qt-5.10/plugins/libpmlibpartedbackendplugin.so
shrinking /nix/store/1la9jl8aa94sn5vxg77pdrf76ljj6llc-kpmcore-3.3.0/lib/libkpmcore.so.3.3.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1la9jl8aa94sn5vxg77pdrf76ljj6llc-kpmcore-3.3.0/lib
patching script interpreter paths in /nix/store/1la9jl8aa94sn5vxg77pdrf76ljj6llc-kpmcore-3.3.0
checking for references to /build in /nix/store/1la9jl8aa94sn5vxg77pdrf76ljj6llc-kpmcore-3.3.0...
postPatchMkspecs
postPatchMkspecs
```
