From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.33 -> 0.6.34
Date: Sat, 31 Mar 2018 11:58:07 +0000
Message-ID: <38209.c377687998@nixpkgs.nixlore.dev>
In-Reply-To: <38209@nixpkgs.nixlore.dev>
References: <38209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38209#issuecomment-377687998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38209&attempt_id=bc4485c5-d9a5-41d8-b556-e0c97d1d8d29)

Attempted: libsolv

Partial log (click to expand)
```
shrinking /nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34/lib64/libsolvext.so.0
shrinking /nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34/lib64/libsolv.so.0
gzipping man pages under /nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34/lib64  /nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34/bin
patching script interpreter paths in /nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34
/nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34/bin/repo2solv.sh: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34...
moving /nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34/lib64/* to /nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34/lib
/nix/store/l4si9bgdiadl4cm2p9x2q68hjc63cs0c-libsolv-0.6.34
```
