From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encfs: 1.9.2 -> 1.9.4
Date: Mon, 26 Feb 2018 08:30:18 +0000
Message-ID: <35634.c368424884@nixpkgs.nixlore.dev>
In-Reply-To: <35634@nixpkgs.nixlore.dev>
References: <35634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35634#issuecomment-368424884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35634&attempt_id=28defb1a-730f-48fc-b9bd-aa1fad92f505)

Partial log (click to expand)
```
shrinking /nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4/bin/encfs
shrinking /nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4/bin/encfsctl
shrinking /nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4/lib/libencfs.so.1.9.4
gzipping man pages under /nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4/lib  /nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4/bin 
patching script interpreter paths in /nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4
/nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4/bin/encfssh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-encfs-1.9.4.drv-0 in /nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4...
/nix/store/cfhzvmll3rjhgrhl4ypv40ap726dlgh2-encfs-1.9.4
```
