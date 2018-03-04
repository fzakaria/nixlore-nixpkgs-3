From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Sun, 04 Mar 2018 20:31:00 +0000
Message-ID: <35482.c370261340@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-370261340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=0f5a5a13-3aa1-4ae2-8203-2a26d56afcf4)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gvxqlw2vxcgan3rgav9z51848x73h5s9-rrootage-0.23a
shrinking /nix/store/gvxqlw2vxcgan3rgav9z51848x73h5s9-rrootage-0.23a/bin/rrootage
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gvxqlw2vxcgan3rgav9z51848x73h5s9-rrootage-0.23a/bin
patching script interpreter paths in /nix/store/gvxqlw2vxcgan3rgav9z51848x73h5s9-rrootage-0.23a
checking for references to /build in /nix/store/gvxqlw2vxcgan3rgav9z51848x73h5s9-rrootage-0.23a...
/nix/store/9h7xv8b4spm5lp5s6p42drdm7w0s74m0-bulletml-0.0.6
/nix/store/gvxqlw2vxcgan3rgav9z51848x73h5s9-rrootage-0.23a
```
