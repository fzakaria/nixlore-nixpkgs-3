From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.libpinyin: 1.9.3 -> 1.10.0
Date: Fri, 20 Apr 2018 12:06:28 +0000
Message-ID: <39231.c383075364@nixpkgs.nixlore.dev>
In-Reply-To: <39231@nixpkgs.nixlore.dev>
References: <39231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39231#issuecomment-383075364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39231&attempt_id=842efca5-f5cf-4637-bc12-16e8b10c5085)

Attempted: ibus-engines.libpinyin

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5xwakphilf2warm88ji2bxbbqw4r3zk5-ibus-libpinyin-1.10.0
shrinking /nix/store/5xwakphilf2warm88ji2bxbbqw4r3zk5-ibus-libpinyin-1.10.0/libexec/ibus-engine-libpinyin
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5xwakphilf2warm88ji2bxbbqw4r3zk5-ibus-libpinyin-1.10.0/libexec
patching script interpreter paths in /nix/store/5xwakphilf2warm88ji2bxbbqw4r3zk5-ibus-libpinyin-1.10.0
/nix/store/5xwakphilf2warm88ji2bxbbqw4r3zk5-ibus-libpinyin-1.10.0/libexec/ibus-setup-libpinyin: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5xwakphilf2warm88ji2bxbbqw4r3zk5-ibus-libpinyin-1.10.0...
/nix/store/5xwakphilf2warm88ji2bxbbqw4r3zk5-ibus-libpinyin-1.10.0
```
