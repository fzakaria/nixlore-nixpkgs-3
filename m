From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 7.1.1 -> 8.0.0
Date: Fri, 09 Mar 2018 18:03:30 +0000
Message-ID: <36678.c371894948@nixpkgs.nixlore.dev>
In-Reply-To: <36678@nixpkgs.nixlore.dev>
References: <36678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36678#issuecomment-371894948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36678&attempt_id=bee2b1b0-1900-40ba-8305-410275c968bc)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0
shrinking /nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0/bin/zlib-flate
shrinking /nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0/bin/qpdf
shrinking /nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0/lib/libqpdf.so.21.0.0
gzipping man pages under /nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0/lib  /nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0/bin
patching script interpreter paths in /nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0
checking for references to /build in /nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0...
/nix/store/qjrs972h5k24qz6mdqcbzg6lagiksg8h-qpdf-8.0.0
```
