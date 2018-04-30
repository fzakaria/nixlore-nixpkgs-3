From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8proc: 2.1.0 -> 2.1.1
Date: Mon, 30 Apr 2018 17:08:04 +0000
Message-ID: <39729.c385463639@nixpkgs.nixlore.dev>
In-Reply-To: <39729@nixpkgs.nixlore.dev>
References: <39729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39729#issuecomment-385463639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39729&attempt_id=8771ba7c-7a9a-4e59-b87e-db8bddb3c4df)

Attempted: utf8proc

Partial log (click to expand)
```
ln -f -s libutf8proc.so.2.1.1 /nix/store/0vxmrig2lfh86pmz07gpcgkb0kcp4lwx-utf8proc-2.1.1/lib/libutf8proc.so
ln -f -s libutf8proc.so.2.1.1 /nix/store/0vxmrig2lfh86pmz07gpcgkb0kcp4lwx-utf8proc-2.1.1/lib/libutf8proc.so.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0vxmrig2lfh86pmz07gpcgkb0kcp4lwx-utf8proc-2.1.1
shrinking /nix/store/0vxmrig2lfh86pmz07gpcgkb0kcp4lwx-utf8proc-2.1.1/lib/libutf8proc.so.2.1.1
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vxmrig2lfh86pmz07gpcgkb0kcp4lwx-utf8proc-2.1.1/lib
patching script interpreter paths in /nix/store/0vxmrig2lfh86pmz07gpcgkb0kcp4lwx-utf8proc-2.1.1
checking for references to /build in /nix/store/0vxmrig2lfh86pmz07gpcgkb0kcp4lwx-utf8proc-2.1.1...
/nix/store/0vxmrig2lfh86pmz07gpcgkb0kcp4lwx-utf8proc-2.1.1
```
