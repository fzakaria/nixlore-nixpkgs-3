From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.14.10 -> 1.14.12
Date: Fri, 09 Mar 2018 16:38:15 +0000
Message-ID: <36487.c371866241@nixpkgs.nixlore.dev>
In-Reply-To: <36487@nixpkgs.nixlore.dev>
References: <36487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36487#issuecomment-371866241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36487&attempt_id=7086ab01-d794-44d6-92ac-b02a96651f81)

Partial log (click to expand)
```
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qrqfiv212mqsxfmdy17lprz0pxad293-cairo-1.14.12-dev/lib  /nix/store/9qrqfiv212mqsxfmdy17lprz0pxad293-cairo-1.14.12-dev/bin 
patching script interpreter paths in /nix/store/9qrqfiv212mqsxfmdy17lprz0pxad293-cairo-1.14.12-dev
/nix/store/9qrqfiv212mqsxfmdy17lprz0pxad293-cairo-1.14.12-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/vv3xi0yh8wfl8j2dd6nj5p7adskpgbdp-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-cairo-1.14.12.drv-0 in /nix/store/9qrqfiv212mqsxfmdy17lprz0pxad293-cairo-1.14.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/cmwsp2zwccsmpyxmva4h4sxmaljbmz0d-cairo-1.14.12-devdoc
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/cmwsp2zwccsmpyxmva4h4sxmaljbmz0d-cairo-1.14.12-devdoc
checking for references to /tmp/nix-build-cairo-1.14.12.drv-0 in /nix/store/cmwsp2zwccsmpyxmva4h4sxmaljbmz0d-cairo-1.14.12-devdoc...
/nix/store/bpsc3alqmrgqq27pzrijdc8xbsjhw021-cairo-1.14.12
```
