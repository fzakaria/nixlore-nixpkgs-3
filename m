From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc49: backport retpoline support
Date: Thu, 03 May 2018 10:14:37 +0000
Message-ID: <39914.c386249380@nixpkgs.nixlore.dev>
In-Reply-To: <39914@nixpkgs.nixlore.dev>
References: <39914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39914#issuecomment-386249380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39914&attempt_id=696f87c0-8e6a-4da2-a6b3-8e33c20e1a1d)

Attempted: gcc49

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gnbszbwsfm008rlig17hq4v8zwc5xkvr-gcc-wrapper-4.9.4
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gnbszbwsfm008rlig17hq4v8zwc5xkvr-gcc-wrapper-4.9.4/bin
patching script interpreter paths in /nix/store/gnbszbwsfm008rlig17hq4v8zwc5xkvr-gcc-wrapper-4.9.4
checking for references to /build in /nix/store/gnbszbwsfm008rlig17hq4v8zwc5xkvr-gcc-wrapper-4.9.4...
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
```
