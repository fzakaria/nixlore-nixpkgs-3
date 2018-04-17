From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.32 -> 5.33
Date: Tue, 17 Apr 2018 13:02:41 +0000
Message-ID: <39063.c381984127@nixpkgs.nixlore.dev>
In-Reply-To: <39063@nixpkgs.nixlore.dev>
References: <39063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39063#issuecomment-381984127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39063&attempt_id=430ff5b7-1153-4078-ba2d-4538d9f2e74f)

Attempted: file

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/70dvy7rhmnls60am7wfqi5kzbawhg3zr-file-5.33
shrinking /nix/store/70dvy7rhmnls60am7wfqi5kzbawhg3zr-file-5.33/bin/file
shrinking /nix/store/70dvy7rhmnls60am7wfqi5kzbawhg3zr-file-5.33/lib/libmagic.so.1.0.0
gzipping man pages under /nix/store/70dvy7rhmnls60am7wfqi5kzbawhg3zr-file-5.33/share/man/
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/70dvy7rhmnls60am7wfqi5kzbawhg3zr-file-5.33/lib  /nix/store/70dvy7rhmnls60am7wfqi5kzbawhg3zr-file-5.33/bin
patching script interpreter paths in /nix/store/70dvy7rhmnls60am7wfqi5kzbawhg3zr-file-5.33
checking for references to /build in /nix/store/70dvy7rhmnls60am7wfqi5kzbawhg3zr-file-5.33...
/nix/store/70dvy7rhmnls60am7wfqi5kzbawhg3zr-file-5.33
```
