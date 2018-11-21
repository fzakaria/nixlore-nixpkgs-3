From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Wed, 21 Nov 2018 22:03:12 +0000
Message-ID: <48519.c440824569@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-440824569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48519&attempt_id=c71bf2ef-8a64-46c6-aa61-a105097b2f17)

Attempted: fwupd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ma4k76jk1ldl7c36narhvcv3xpvzxk8z-fwupd-1.1.2-installedTests
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ma4k76jk1ldl7c36narhvcv3xpvzxk8z-fwupd-1.1.2-installedTests
checking for references to /build in /nix/store/ma4k76jk1ldl7c36narhvcv3xpvzxk8z-fwupd-1.1.2-installedTests...
Wrapping program /nix/store/f65863mkcdjvr1pgkwfsmk0ajgm6jgh3-fwupd-1.1.2/bin/fwupdmgr
Wrapping program /nix/store/f65863mkcdjvr1pgkwfsmk0ajgm6jgh3-fwupd-1.1.2/bin/dfu-tool
Wrapping program /nix/store/f65863mkcdjvr1pgkwfsmk0ajgm6jgh3-fwupd-1.1.2/libexec/fwupd/fwupd
Wrapping program /nix/store/f65863mkcdjvr1pgkwfsmk0ajgm6jgh3-fwupd-1.1.2/libexec/fwupd/fwupdate
Wrapping program /nix/store/f65863mkcdjvr1pgkwfsmk0ajgm6jgh3-fwupd-1.1.2/libexec/fwupd/fwupdtool
/nix/store/f65863mkcdjvr1pgkwfsmk0ajgm6jgh3-fwupd-1.1.2
```
