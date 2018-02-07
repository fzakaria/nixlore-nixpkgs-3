From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.3.2 -> 2.6
Date: Wed, 07 Feb 2018 08:08:15 +0000
Message-ID: <32799.c363688731@nixpkgs.nixlore.dev>
In-Reply-To: <32799@nixpkgs.nixlore.dev>
References: <32799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32799#issuecomment-363688731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.32799&attempt_id=dc8fd04b-4f7c-4094-8762-1c617c949ef3)

Partial log (click to expand)
```
Installing collected packages: Mnemosyne
Successfully installed Mnemosyne-2.6
/tmp/nix-build-mnemosyne-2.6.drv-0/Mnemosyne-2.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qaijf5q79k77kldjk2nwcp5chddgna35-mnemosyne-2.6
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qaijf5q79k77kldjk2nwcp5chddgna35-mnemosyne-2.6/lib  /nix/store/qaijf5q79k77kldjk2nwcp5chddgna35-mnemosyne-2.6/bin 
patching script interpreter paths in /nix/store/qaijf5q79k77kldjk2nwcp5chddgna35-mnemosyne-2.6
checking for references to /tmp/nix-build-mnemosyne-2.6.drv-0 in /nix/store/qaijf5q79k77kldjk2nwcp5chddgna35-mnemosyne-2.6...
wrapping `/nix/store/qaijf5q79k77kldjk2nwcp5chddgna35-mnemosyne-2.6/bin/mnemosyne'...
```
