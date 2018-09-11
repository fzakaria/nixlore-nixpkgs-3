From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdsh: set default module to ssh, remove obsolete fixes
Date: Tue, 11 Sep 2018 15:51:06 +0000
Message-ID: <46528.c420322804@nixpkgs.nixlore.dev>
In-Reply-To: <46528@nixpkgs.nixlore.dev>
References: <46528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46528#issuecomment-420322804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46528&attempt_id=0edb0622-2229-422f-8cf4-c7e14c82bc25)

Attempted: pdsh

Partial log (click to expand)
```
shrinking /nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33/lib/pdsh/sshcmd.so
shrinking /nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33/lib/pdsh/xcpucmd.so
shrinking /nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33/lib/pdsh/xrcmd.so
gzipping man pages under /nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33/lib  /nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33/bin
patching script interpreter paths in /nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33
/nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33/bin/dshbak: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33...
/nix/store/qkqs6hfby9015cxzp4lllg99vqndmzi7-pdsh-2.33
```
