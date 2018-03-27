From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.3 -> 1.3.4
Date: Tue, 27 Mar 2018 10:09:33 +0000
Message-ID: <37906.c376470836@nixpkgs.nixlore.dev>
In-Reply-To: <37906@nixpkgs.nixlore.dev>
References: <37906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37906#issuecomment-376470836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37906&attempt_id=640ef7d8-c044-409b-85b5-83542ae754bc)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4/bin/zstd
shrinking /nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4/lib/libzstd.so.1.3.4
gzipping man pages under /nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4/lib  /nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4/bin
patching script interpreter paths in /nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4
/nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4...
/nix/store/ikndl5afgr9jjqrfyca63l2w5llj841r-zstd-1.3.4
```
