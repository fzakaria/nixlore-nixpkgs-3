From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.3 -> 1.3.4
Date: Tue, 27 Mar 2018 10:07:29 +0000
Message-ID: <37906.c376470231@nixpkgs.nixlore.dev>
In-Reply-To: <37906@nixpkgs.nixlore.dev>
References: <37906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37906#issuecomment-376470231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37906&attempt_id=2c640445-b1d7-49c2-bad9-51e3172f8b03)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4/lib/libzstd.so.1.3.4
shrinking /nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4/bin/zstd
gzipping man pages under /nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4/lib  /nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4/bin
patching script interpreter paths in /nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4
/nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4...
/nix/store/l4z9cpa9vgfhj80m697f2ng51ibras4d-zstd-1.3.4
```
