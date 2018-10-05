From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix icc profile validation
Date: Fri, 05 Oct 2018 07:27:23 +0000
Message-ID: <47903.c427271609@nixpkgs.nixlore.dev>
In-Reply-To: <47903@nixpkgs.nixlore.dev>
References: <47903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47903#issuecomment-427271609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47903&attempt_id=aa9af791-b81f-4186-8117-afb0c3ac5fb5)

Attempted: ghostscript

Partial log (click to expand)
```
/nix/store/38a415gm0x2h5pl2i0l4x483p7rdyvcg-ghostscript-9.24/bin/unix-lpr.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/38a415gm0x2h5pl2i0l4x483p7rdyvcg-ghostscript-9.24/bin/pdf2ps: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/38a415gm0x2h5pl2i0l4x483p7rdyvcg-ghostscript-9.24/bin/eps2eps: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/38a415gm0x2h5pl2i0l4x483p7rdyvcg-ghostscript-9.24/bin/lprsetup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/772rs1sw0s3n2b4855yq4hkdw1bpcm3h-ghostscript-9.24-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/772rs1sw0s3n2b4855yq4hkdw1bpcm3h-ghostscript-9.24-man
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hph177sqkx42c6vddnr0pcyfi68jvaqn-ghostscript-9.24-doc
/nix/store/38a415gm0x2h5pl2i0l4x483p7rdyvcg-ghostscript-9.24
```
