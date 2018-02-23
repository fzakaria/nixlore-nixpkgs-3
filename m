From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: apply patch for CVE-2018-6544
Date: Fri, 23 Feb 2018 19:11:43 +0000
Message-ID: <35414.c368109660@nixpkgs.nixlore.dev>
In-Reply-To: <35414@nixpkgs.nixlore.dev>
References: <35414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35414#issuecomment-368109660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35414&attempt_id=6cd5c4ac-69e2-413c-b760-ac492bd14144)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m48zfdk1n7g679mdyy8ck4j44w85nn60-mupdf-1.12.0-man
gzipping man pages under /nix/store/m48zfdk1n7g679mdyy8ck4j44w85nn60-mupdf-1.12.0-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/m48zfdk1n7g679mdyy8ck4j44w85nn60-mupdf-1.12.0-man
checking for references to /build in /nix/store/m48zfdk1n7g679mdyy8ck4j44w85nn60-mupdf-1.12.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/39a3wm825wrvik5x5wxdmdqfcyvh71qc-mupdf-1.12.0-doc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/39a3wm825wrvik5x5wxdmdqfcyvh71qc-mupdf-1.12.0-doc
checking for references to /build in /nix/store/39a3wm825wrvik5x5wxdmdqfcyvh71qc-mupdf-1.12.0-doc...
/nix/store/0mpb2njsgk26ylwj9wgz48jqlrn9ylv2-mupdf-1.12.0-bin
```
