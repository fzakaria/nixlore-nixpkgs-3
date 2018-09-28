From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcb: 1.13 -> 1.13.1
Date: Fri, 28 Sep 2018 07:47:10 +0000
Message-ID: <47450.c425351987@nixpkgs.nixlore.dev>
In-Reply-To: <47450@nixpkgs.nixlore.dev>
References: <47450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47450#issuecomment-425351987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47450&attempt_id=6a6d4731-cb01-402b-81a8-8c0c972dc630)

Attempted: xorg.libxcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2agsdqadv8q4xaa4c821i3v2viwfgc22-libxcb-1.13.1-man
gzipping man pages under /nix/store/2agsdqadv8q4xaa4c821i3v2viwfgc22-libxcb-1.13.1-man/share/man/
strip is /nix/store/m35y41zxaz7klzijlz5hz8yk81vcwn2b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2agsdqadv8q4xaa4c821i3v2viwfgc22-libxcb-1.13.1-man
checking for references to /build in /nix/store/2agsdqadv8q4xaa4c821i3v2viwfgc22-libxcb-1.13.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/2fb0b4arji35i1rsmh67gncz9mcw4kzn-libxcb-1.13.1-doc
strip is /nix/store/m35y41zxaz7klzijlz5hz8yk81vcwn2b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2fb0b4arji35i1rsmh67gncz9mcw4kzn-libxcb-1.13.1-doc
checking for references to /build in /nix/store/2fb0b4arji35i1rsmh67gncz9mcw4kzn-libxcb-1.13.1-doc...
/nix/store/h1kh9r6hhqq8vi9cnnlysacl5bbnm8vy-libxcb-1.13.1
```
