From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: alias to google-gflags
Date: Tue, 17 Apr 2018 15:41:33 +0000
Message-ID: <39075.c382039846@nixpkgs.nixlore.dev>
In-Reply-To: <39075@nixpkgs.nixlore.dev>
References: <39075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39075#issuecomment-382039846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39075&attempt_id=f7079ed6-1250-4d89-860d-109b14256e22)

Attempted: gflags

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sj3smj1ra5bjw68nardciwdhdcc441w2-google-gflags-2.2.1
shrinking /nix/store/sj3smj1ra5bjw68nardciwdhdcc441w2-google-gflags-2.2.1/lib/libgflags_nothreads.so.2.2.1
shrinking /nix/store/sj3smj1ra5bjw68nardciwdhdcc441w2-google-gflags-2.2.1/lib/libgflags.so.2.2.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sj3smj1ra5bjw68nardciwdhdcc441w2-google-gflags-2.2.1/lib  /nix/store/sj3smj1ra5bjw68nardciwdhdcc441w2-google-gflags-2.2.1/bin
patching script interpreter paths in /nix/store/sj3smj1ra5bjw68nardciwdhdcc441w2-google-gflags-2.2.1
/nix/store/sj3smj1ra5bjw68nardciwdhdcc441w2-google-gflags-2.2.1/bin/gflags_completions.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/sj3smj1ra5bjw68nardciwdhdcc441w2-google-gflags-2.2.1...
/nix/store/sj3smj1ra5bjw68nardciwdhdcc441w2-google-gflags-2.2.1
```
