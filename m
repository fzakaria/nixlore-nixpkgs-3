From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: 2.2.1 -> 2.3.0
Date: Thu, 29 Mar 2018 23:34:47 +0000
Message-ID: <38087.c377403737@nixpkgs.nixlore.dev>
In-Reply-To: <38087@nixpkgs.nixlore.dev>
References: <38087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38087#issuecomment-377403737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38087&attempt_id=7501f3a2-8000-416d-a3b5-fdc73b177522)

Attempted: libqalculate

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8wq40wkbw6dvi5wblrilvxpwj17ycj8n-libqalculate-2.3.0-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8wq40wkbw6dvi5wblrilvxpwj17ycj8n-libqalculate-2.3.0-dev/lib
patching script interpreter paths in /nix/store/8wq40wkbw6dvi5wblrilvxpwj17ycj8n-libqalculate-2.3.0-dev
checking for references to /build in /nix/store/8wq40wkbw6dvi5wblrilvxpwj17ycj8n-libqalculate-2.3.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/mrvzyg6smg9fdq98hfcinhgc20zddxyb-libqalculate-2.3.0-doc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/mrvzyg6smg9fdq98hfcinhgc20zddxyb-libqalculate-2.3.0-doc
checking for references to /build in /nix/store/mrvzyg6smg9fdq98hfcinhgc20zddxyb-libqalculate-2.3.0-doc...
/nix/store/dq0p4w0kjdwwgsa5xl8yvjbx5xv45fw5-libqalculate-2.3.0
```
