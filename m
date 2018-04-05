From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: 3.3.12 -> 3.3.13
Date: Thu, 05 Apr 2018 17:54:17 +0000
Message-ID: <38482.c379022266@nixpkgs.nixlore.dev>
In-Reply-To: <38482@nixpkgs.nixlore.dev>
References: <38482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38482#issuecomment-379022266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38482&attempt_id=3daaecc6-e5a9-498c-aabc-a7912105f2f6)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13/bin/free
shrinking /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13/bin/ps
shrinking /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13/lib/libprocps.so.6.1.0
gzipping man pages under /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13/lib  /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13/bin  /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13/sbin
patching script interpreter paths in /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13
checking for references to /build in /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13...
moving /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13/sbin/* to /nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13/bin
/nix/store/aip0anz8hd4g6jjpv95ys4yrx1d76wk9-procps-3.3.13
```
