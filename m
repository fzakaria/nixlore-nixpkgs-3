From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfan: 0.6 -> 0.6.2
Date: Thu, 08 Mar 2018 16:24:01 +0000
Message-ID: <36531.c371539413@nixpkgs.nixlore.dev>
In-Reply-To: <36531@nixpkgs.nixlore.dev>
References: <36531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36531#issuecomment-371539413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36531&attempt_id=ac736be0-c568-457f-b54b-f4a9bd7688a6)

Partial log (click to expand)
```
ln -s gfan gfan_list
ln -s gfan gfan_version
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xk0g2ilgd6728lvl8mp5ahmyj54jkd2v-gfan-0.6.2
shrinking /nix/store/xk0g2ilgd6728lvl8mp5ahmyj54jkd2v-gfan-0.6.2/bin/gfan
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xk0g2ilgd6728lvl8mp5ahmyj54jkd2v-gfan-0.6.2/bin
patching script interpreter paths in /nix/store/xk0g2ilgd6728lvl8mp5ahmyj54jkd2v-gfan-0.6.2
checking for references to /build in /nix/store/xk0g2ilgd6728lvl8mp5ahmyj54jkd2v-gfan-0.6.2...
/nix/store/xk0g2ilgd6728lvl8mp5ahmyj54jkd2v-gfan-0.6.2
```
