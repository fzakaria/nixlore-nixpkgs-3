From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fldigi: 3.23.15 -> 4.0.16
Date: Thu, 08 Mar 2018 15:29:35 +0000
Message-ID: <36517.c371521733@nixpkgs.nixlore.dev>
In-Reply-To: <36517@nixpkgs.nixlore.dev>
References: <36517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36517#issuecomment-371521733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36517&attempt_id=f8e58950-bee0-445c-9e64-e6d272cfac56)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v9878cs8i692b0rbsr8yp0lcxrk0v5mc-fldigi-4.0.16
shrinking /nix/store/v9878cs8i692b0rbsr8yp0lcxrk0v5mc-fldigi-4.0.16/bin/flarq
shrinking /nix/store/v9878cs8i692b0rbsr8yp0lcxrk0v5mc-fldigi-4.0.16/bin/fldigi
gzipping man pages under /nix/store/v9878cs8i692b0rbsr8yp0lcxrk0v5mc-fldigi-4.0.16/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v9878cs8i692b0rbsr8yp0lcxrk0v5mc-fldigi-4.0.16/bin
patching script interpreter paths in /nix/store/v9878cs8i692b0rbsr8yp0lcxrk0v5mc-fldigi-4.0.16
checking for references to /build in /nix/store/v9878cs8i692b0rbsr8yp0lcxrk0v5mc-fldigi-4.0.16...
/nix/store/v9878cs8i692b0rbsr8yp0lcxrk0v5mc-fldigi-4.0.16
```
