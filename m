From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Wed, 29 Aug 2018 14:19:42 +0000
Message-ID: <45744.c416970935@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-416970935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=4ac9bb57-f79f-43a4-9993-f9e28e1e75a2)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/v8xyys6lh1gkr9p27831jlznjb35h6gx-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/v8xyys6lh1gkr9p27831jlznjb35h6gx-findutils-4.6.0/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/v8xyys6lh1gkr9p27831jlznjb35h6gx-findutils-4.6.0/libexec  /nix/store/v8xyys6lh1gkr9p27831jlznjb35h6gx-findutils-4.6.0/bin
checking for references to /build in /nix/store/v8xyys6lh1gkr9p27831jlznjb35h6gx-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/2f0cganj3gdb064m743hzf8bn92chm8x-findutils-4.6.0-info
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/2f0cganj3gdb064m743hzf8bn92chm8x-findutils-4.6.0-info...
building '/nix/store/0hadmsl3b35ds4xv3p435rryz0bmk63h-stdenv-linux.drv'...
/nix/store/42xn0awn7syyq8n05x99mfp8daiccijk-stdenv-linux
```
