From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixnote2: fix icon and version
Date: Fri, 09 Mar 2018 12:18:49 +0000
Message-ID: <36631.c371797734@nixpkgs.nixlore.dev>
In-Reply-To: <36631@nixpkgs.nixlore.dev>
References: <36631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36631#issuecomment-371797734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36631&attempt_id=f0bb9b57-894b-4f18-969f-27b41db964bd)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3yw5yrvpf81bfywkx5c4b0wybly30hz2-nixnote2-2.0.2
shrinking /nix/store/3yw5yrvpf81bfywkx5c4b0wybly30hz2-nixnote2-2.0.2/bin/nixnote2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3yw5yrvpf81bfywkx5c4b0wybly30hz2-nixnote2-2.0.2/bin
patching script interpreter paths in /nix/store/3yw5yrvpf81bfywkx5c4b0wybly30hz2-nixnote2-2.0.2
checking for references to /build in /nix/store/3yw5yrvpf81bfywkx5c4b0wybly30hz2-nixnote2-2.0.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/3yw5yrvpf81bfywkx5c4b0wybly30hz2-nixnote2-2.0.2
```
