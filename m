From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sat, 06 Oct 2018 11:23:55 +0000
Message-ID: <47965.c427566274@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-427566274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=8b281f20-8333-4f9e-8618-f5fe7fdc0c1c)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6/lib/libzstd.so.1.3.6
shrinking /nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6/bin/zstd
gzipping man pages under /nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6/lib  /nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6
/nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6...
/nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6
```
