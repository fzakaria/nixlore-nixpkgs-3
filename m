From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: fix SSH filter script; clean up build inputs
Date: Mon, 09 Apr 2018 23:44:28 +0000
Message-ID: <38660.c379927217@nixpkgs.nixlore.dev>
In-Reply-To: <38660@nixpkgs.nixlore.dev>
References: <38660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38660#issuecomment-379927217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38660&attempt_id=cbc9c13e-0f78-4c4b-8c38-21a3e5414123)

Attempted: btrbk

Partial log (click to expand)
```
gzipping man pages under /nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1/lib  /nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1/sbin
patching script interpreter paths in /nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1
/nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1/sbin/.btrbk-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1/share/btrbk/scripts/ssh_filter_btrbk.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1/share/btrbk/scripts/btrbk-mail: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1/share/btrbk/scripts/raw_suffix2sidecar: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1...
moving /nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1/sbin/* to /nix/store/z4g8xm37h2a1fn85i1hggqj60i3j2m5j-btrbk-0.26.1/bin
```
