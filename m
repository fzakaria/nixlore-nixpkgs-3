From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.0.0 -> 8.0.2
Date: Sat, 31 Mar 2018 00:56:54 +0000
Message-ID: <38159.c377654098@nixpkgs.nixlore.dev>
In-Reply-To: <38159@nixpkgs.nixlore.dev>
References: <38159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38159#issuecomment-377654098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38159&attempt_id=ae791ba7-f31e-43aa-8173-64e317362d03)

Attempted: qpdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2
shrinking /nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2/bin/zlib-flate
shrinking /nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2/bin/qpdf
shrinking /nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2/lib/libqpdf.so.21.0.2
gzipping man pages under /nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2/lib  /nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2/bin
patching script interpreter paths in /nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2
checking for references to /build in /nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2...
/nix/store/acriq0v9gbgzcpfn3bs6rzwfsgbwfh7c-qpdf-8.0.2
```
