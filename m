From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpst: 0.6.70 -> 0.6.71
Date: Tue, 27 Feb 2018 06:04:07 +0000
Message-ID: <35796.c368757828@nixpkgs.nixlore.dev>
In-Reply-To: <35796@nixpkgs.nixlore.dev>
References: <35796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35796#issuecomment-368757828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35796&attempt_id=fb1fda17-1e20-4d9c-bca3-651cd7b14f97)

Partial log (click to expand)
```
shrinking /nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71/bin/readpst
shrinking /nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71/bin/lspst
shrinking /nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71/bin/pst2ldif
shrinking /nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71/lib/python2.7/site-packages/_libpst.so
gzipping man pages under /nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71/lib  /nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71/bin 
patching script interpreter paths in /nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71
checking for references to /tmp/nix-build-libpst-0.6.71.drv-0 in /nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71...
/nix/store/xlx0625qp0sh74bp7h2g786an5kmhv75-libpst-0.6.71
```
