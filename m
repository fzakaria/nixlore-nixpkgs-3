From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: 0.7 -> 0.8
Date: Sat, 17 Mar 2018 12:39:59 +0000
Message-ID: <37105.c373917125@nixpkgs.nixlore.dev>
In-Reply-To: <37105@nixpkgs.nixlore.dev>
References: <37105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37105#issuecomment-373917125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37105&attempt_id=a87ea924-2af5-4f22-9473-7d7692e9a8f4)

Attempted: st

Partial log (click to expand)
```
Please see the README file regarding the terminfo entry of st.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h9h7wy34sr9pwi4lzzhb5mdpi4bp3ym8-st-0.8
shrinking /nix/store/h9h7wy34sr9pwi4lzzhb5mdpi4bp3ym8-st-0.8/bin/st
gzipping man pages under /nix/store/h9h7wy34sr9pwi4lzzhb5mdpi4bp3ym8-st-0.8/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9h7wy34sr9pwi4lzzhb5mdpi4bp3ym8-st-0.8/bin
patching script interpreter paths in /nix/store/h9h7wy34sr9pwi4lzzhb5mdpi4bp3ym8-st-0.8
checking for references to /build in /nix/store/h9h7wy34sr9pwi4lzzhb5mdpi4bp3ym8-st-0.8...
/nix/store/h9h7wy34sr9pwi4lzzhb5mdpi4bp3ym8-st-0.8
```
