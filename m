From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfontsel: 1.0.5 -> 1.0.6
Date: Fri, 16 Mar 2018 03:28:57 +0000
Message-ID: <37145.c373592877@nixpkgs.nixlore.dev>
In-Reply-To: <37145@nixpkgs.nixlore.dev>
References: <37145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37145#issuecomment-373592877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37145&attempt_id=d404eda0-ed8f-48be-a688-9fc5b8e33f30)

Attempted: xfontsel

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xfontsel-1.0.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/96zhy1sv3x7cmx05rvjj1ciyf6q4k9bk-xfontsel-1.0.6
shrinking /nix/store/96zhy1sv3x7cmx05rvjj1ciyf6q4k9bk-xfontsel-1.0.6/bin/.xfontsel-wrapped
gzipping man pages under /nix/store/96zhy1sv3x7cmx05rvjj1ciyf6q4k9bk-xfontsel-1.0.6/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/96zhy1sv3x7cmx05rvjj1ciyf6q4k9bk-xfontsel-1.0.6/bin
patching script interpreter paths in /nix/store/96zhy1sv3x7cmx05rvjj1ciyf6q4k9bk-xfontsel-1.0.6
checking for references to /build in /nix/store/96zhy1sv3x7cmx05rvjj1ciyf6q4k9bk-xfontsel-1.0.6...
/nix/store/96zhy1sv3x7cmx05rvjj1ciyf6q4k9bk-xfontsel-1.0.6
```
