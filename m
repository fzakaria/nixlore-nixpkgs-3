From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-decode: init at git-2017-09-18
Date: Mon, 05 Feb 2018 13:23:12 +0000
Message-ID: <34599.c363083025@nixpkgs.nixlore.dev>
In-Reply-To: <34599@nixpkgs.nixlore.dev>
References: <34599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34599#issuecomment-363083025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34599&attempt_id=64ee27b9-39ad-4e79-826f-7047f385353e)

Partial log (click to expand)
```
                          ^~
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/irza1lmv0hlb0l3viw9w40pn1zx60flb-edid-decode-unstable
shrinking /nix/store/irza1lmv0hlb0l3viw9w40pn1zx60flb-edid-decode-unstable/bin/edid-decode
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/irza1lmv0hlb0l3viw9w40pn1zx60flb-edid-decode-unstable/bin
patching script interpreter paths in /nix/store/irza1lmv0hlb0l3viw9w40pn1zx60flb-edid-decode-unstable
checking for references to /build in /nix/store/irza1lmv0hlb0l3viw9w40pn1zx60flb-edid-decode-unstable...
/nix/store/irza1lmv0hlb0l3viw9w40pn1zx60flb-edid-decode-unstable
```
