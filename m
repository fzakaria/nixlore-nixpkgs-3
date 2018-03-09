From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 7.1.1 -> 8.0.0
Date: Fri, 09 Mar 2018 18:06:26 +0000
Message-ID: <36678.c371895912@nixpkgs.nixlore.dev>
In-Reply-To: <36678@nixpkgs.nixlore.dev>
References: <36678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36678#issuecomment-371895912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36678&attempt_id=f26b9d50-da15-4e4e-b58a-d1b0868b22a6)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0
shrinking /nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0/lib/libqpdf.so.21.0.0
shrinking /nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0/bin/qpdf
shrinking /nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0/bin/zlib-flate
gzipping man pages under /nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0/lib  /nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0/bin 
patching script interpreter paths in /nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0
checking for references to /tmp/nix-build-qpdf-8.0.0.drv-0 in /nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0...
/nix/store/788zbmljyhaj8y93k7q5lqpah0c9pcz0-qpdf-8.0.0
```
