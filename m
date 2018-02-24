From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: init at 2018-02-23
Date: Sat, 24 Feb 2018 22:36:05 +0000
Message-ID: <35490.c368265724@nixpkgs.nixlore.dev>
In-Reply-To: <35490@nixpkgs.nixlore.dev>
References: <35490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35490#issuecomment-368265724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35490&attempt_id=12c81ee8-59af-4848-a1ea-de5676a0232f)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aq44h6g08b1bxkfwzry1ppv0vpfnbr0f-rpcs3-2018-02-23
shrinking /nix/store/aq44h6g08b1bxkfwzry1ppv0vpfnbr0f-rpcs3-2018-02-23/bin/rpcs3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/aq44h6g08b1bxkfwzry1ppv0vpfnbr0f-rpcs3-2018-02-23/bin 
patching script interpreter paths in /nix/store/aq44h6g08b1bxkfwzry1ppv0vpfnbr0f-rpcs3-2018-02-23
checking for references to /tmp/nix-build-rpcs3-2018-02-23.drv-0 in /nix/store/aq44h6g08b1bxkfwzry1ppv0vpfnbr0f-rpcs3-2018-02-23...
postPatchMkspecs
/nix/store/aq44h6g08b1bxkfwzry1ppv0vpfnbr0f-rpcs3-2018-02-23
```
