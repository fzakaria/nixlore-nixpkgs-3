From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkeyboardconfig: 2.23.1 -> 2.24, Fixes issue with polish symbols syntax
Date: Sun, 08 Jul 2018 21:37:06 +0000
Message-ID: <43232.c403319113@nixpkgs.nixlore.dev>
In-Reply-To: <43232@nixpkgs.nixlore.dev>
References: <43232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43232#issuecomment-403319113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43232&attempt_id=a70d54dc-3c8f-4d83-ae3f-2524430a8361)

Attempted: xorg.xkeyboardconfig

Partial log (click to expand)
```
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c -m 644 xkeyboard-config.pc '/nix/store/lasbcgihxqrlpbmy2gkyjqz999cq7pwk-xkeyboard-config-2.23.1/share/pkgconfig'
make[2]: Leaving directory '/build/xkeyboard-config-2.24'
make[1]: Leaving directory '/build/xkeyboard-config-2.24'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lasbcgihxqrlpbmy2gkyjqz999cq7pwk-xkeyboard-config-2.23.1
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lasbcgihxqrlpbmy2gkyjqz999cq7pwk-xkeyboard-config-2.23.1/lib
patching script interpreter paths in /nix/store/lasbcgihxqrlpbmy2gkyjqz999cq7pwk-xkeyboard-config-2.23.1
checking for references to /build in /nix/store/lasbcgihxqrlpbmy2gkyjqz999cq7pwk-xkeyboard-config-2.23.1...
```
