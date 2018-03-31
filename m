From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: rename strlcat/strlcpy to avoid conflicts, patch to fix w/musl
Date: Sat, 31 Mar 2018 05:37:47 +0000
Message-ID: <38176.c377667995@nixpkgs.nixlore.dev>
In-Reply-To: <38176@nixpkgs.nixlore.dev>
References: <38176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38176#issuecomment-377667995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38176&attempt_id=ff47177a-8e67-49ac-a208-2dcba7c84b71)

Attempted: icewm

Partial log (click to expand)
```
shrinking /nix/store/xyk8j2bwbggzjvj914d6r395wqyknr3a-icewm-1.4.2/bin/icesh
shrinking /nix/store/xyk8j2bwbggzjvj914d6r395wqyknr3a-icewm-1.4.2/bin/icewm
shrinking /nix/store/xyk8j2bwbggzjvj914d6r395wqyknr3a-icewm-1.4.2/bin/icehelp
shrinking /nix/store/xyk8j2bwbggzjvj914d6r395wqyknr3a-icewm-1.4.2/bin/icewm-menu-fdo
gzipping man pages under /nix/store/xyk8j2bwbggzjvj914d6r395wqyknr3a-icewm-1.4.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyk8j2bwbggzjvj914d6r395wqyknr3a-icewm-1.4.2/bin
patching script interpreter paths in /nix/store/xyk8j2bwbggzjvj914d6r395wqyknr3a-icewm-1.4.2
/nix/store/xyk8j2bwbggzjvj914d6r395wqyknr3a-icewm-1.4.2/bin/icewm-set-gnomewm: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/xyk8j2bwbggzjvj914d6r395wqyknr3a-icewm-1.4.2...
```
