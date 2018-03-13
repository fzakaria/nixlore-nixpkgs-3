From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsemanage: fix build w/gcc7
Date: Tue, 13 Mar 2018 21:50:41 +0000
Message-ID: <36936.c372830790@nixpkgs.nixlore.dev>
In-Reply-To: <36936@nixpkgs.nixlore.dev>
References: <36936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36936#issuecomment-372830790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36936&attempt_id=fce27624-c785-4798-8d6f-98d129247b07)

Attempted: libsemanage

Partial log (click to expand)
```
install -m 755 semanage_migrate_store /nix/store/03vgd3asw8ysq27i63jsgh56mskl6sak-libsemanage-2.4/libexec/selinux/
make[1]: Leaving directory '/build/libsemanage-2.4/utils'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/03vgd3asw8ysq27i63jsgh56mskl6sak-libsemanage-2.4
shrinking /nix/store/03vgd3asw8ysq27i63jsgh56mskl6sak-libsemanage-2.4/lib/libsemanage.so.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/03vgd3asw8ysq27i63jsgh56mskl6sak-libsemanage-2.4/lib  /nix/store/03vgd3asw8ysq27i63jsgh56mskl6sak-libsemanage-2.4/libexec
patching script interpreter paths in /nix/store/03vgd3asw8ysq27i63jsgh56mskl6sak-libsemanage-2.4
checking for references to /build in /nix/store/03vgd3asw8ysq27i63jsgh56mskl6sak-libsemanage-2.4...
/nix/store/03vgd3asw8ysq27i63jsgh56mskl6sak-libsemanage-2.4
```
