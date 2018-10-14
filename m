From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.19.1 -> 5.20
Date: Sun, 14 Oct 2018 00:23:50 +0000
Message-ID: <48349.c429586170@nixpkgs.nixlore.dev>
In-Reply-To: <48349@nixpkgs.nixlore.dev>
References: <48349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48349#issuecomment-429586170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48349&attempt_id=b73ec582-9d54-4e10-8e60-36123e0095f4)

Attempted: wcslib

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rppy460pzyvn9id2zy4khg75f0w5ay5j-wcslib-5.20
shrinking /nix/store/rppy460pzyvn9id2zy4khg75f0w5ay5j-wcslib-5.20/bin/fitshdr
shrinking /nix/store/rppy460pzyvn9id2zy4khg75f0w5ay5j-wcslib-5.20/lib/libwcs.so.5.20
gzipping man pages under /nix/store/rppy460pzyvn9id2zy4khg75f0w5ay5j-wcslib-5.20/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rppy460pzyvn9id2zy4khg75f0w5ay5j-wcslib-5.20/lib  /nix/store/rppy460pzyvn9id2zy4khg75f0w5ay5j-wcslib-5.20/bin
patching script interpreter paths in /nix/store/rppy460pzyvn9id2zy4khg75f0w5ay5j-wcslib-5.20
checking for references to /build in /nix/store/rppy460pzyvn9id2zy4khg75f0w5ay5j-wcslib-5.20...
/nix/store/rppy460pzyvn9id2zy4khg75f0w5ay5j-wcslib-5.20
```
