From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: 34 -> 35
Date: Thu, 12 Apr 2018 15:32:39 +0000
Message-ID: <38853.c380847491@nixpkgs.nixlore.dev>
In-Reply-To: <38853@nixpkgs.nixlore.dev>
References: <38853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38853#issuecomment-380847491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38853&attempt_id=b4e18152-0cdf-4941-9420-476ef7cd1db4)

Attempted: efivar

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35
shrinking /nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35/bin/efivar
shrinking /nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35/lib/libefivar.so.1.35
shrinking /nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35/lib/libefiboot.so.1.35
gzipping man pages under /nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35/lib  /nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35/bin
patching script interpreter paths in /nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35
checking for references to /tmp/nix-build-efivar-35.drv-0 in /nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35...
/nix/store/09zlj936d2jvjwdmj9c9f843fd86bcs3-efivar-35
```
