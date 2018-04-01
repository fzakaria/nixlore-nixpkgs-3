From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: fix build on case-insensitive filesystems
Date: Sun, 01 Apr 2018 07:19:30 +0000
Message-ID: <38157.c377768129@nixpkgs.nixlore.dev>
In-Reply-To: <38157@nixpkgs.nixlore.dev>
References: <38157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38157#issuecomment-377768129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38157&attempt_id=1b50d84a-1d44-42aa-a093-5821b030d530)

Attempted: gflags

Partial log (click to expand)
```
-- Installing: /nix/store/kbs71v6py5155axxx6d9wc02gvgfa4z7-gflags-2.2.1/bin/gflags_completions.sh
-- Installing: /nix/store/kbs71v6py5155axxx6d9wc02gvgfa4z7-gflags-2.2.1/lib/pkgconfig/gflags.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kbs71v6py5155axxx6d9wc02gvgfa4z7-gflags-2.2.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kbs71v6py5155axxx6d9wc02gvgfa4z7-gflags-2.2.1/lib  /nix/store/kbs71v6py5155axxx6d9wc02gvgfa4z7-gflags-2.2.1/bin
patching script interpreter paths in /nix/store/kbs71v6py5155axxx6d9wc02gvgfa4z7-gflags-2.2.1
/nix/store/kbs71v6py5155axxx6d9wc02gvgfa4z7-gflags-2.2.1/bin/gflags_completions.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-gflags-2.2.1.drv-0 in /nix/store/kbs71v6py5155axxx6d9wc02gvgfa4z7-gflags-2.2.1...
/nix/store/kbs71v6py5155axxx6d9wc02gvgfa4z7-gflags-2.2.1
```
