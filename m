From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.41 -> 2.42
Date: Sun, 08 Apr 2018 06:01:29 +0000
Message-ID: <38601.c379523195@nixpkgs.nixlore.dev>
In-Reply-To: <38601@nixpkgs.nixlore.dev>
References: <38601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38601#issuecomment-379523195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38601&attempt_id=e0b312b6-69a4-4bda-a7f9-2d3455c39c20)

Attempted: asymptote

Partial log (click to expand)
```
renamed '/nix/store/2qw7zf6brwdbj56dbrn9342s3l51j2d1-asymptote-2.42/share/info/asymptote/asymptote.info' -> '/nix/store/2qw7zf6brwdbj56dbrn9342s3l51j2d1-asymptote-2.42/share/info/asymptote.info'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2qw7zf6brwdbj56dbrn9342s3l51j2d1-asymptote-2.42
shrinking /nix/store/2qw7zf6brwdbj56dbrn9342s3l51j2d1-asymptote-2.42/bin/asy
gzipping man pages under /nix/store/2qw7zf6brwdbj56dbrn9342s3l51j2d1-asymptote-2.42/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qw7zf6brwdbj56dbrn9342s3l51j2d1-asymptote-2.42/bin
patching script interpreter paths in /nix/store/2qw7zf6brwdbj56dbrn9342s3l51j2d1-asymptote-2.42
/nix/store/2qw7zf6brwdbj56dbrn9342s3l51j2d1-asymptote-2.42/share/asymptote/GUI/xasyVersion.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /build in /nix/store/2qw7zf6brwdbj56dbrn9342s3l51j2d1-asymptote-2.42...
```
