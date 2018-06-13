From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.5.8 -> 1.5.8.2
Date: Wed, 13 Jun 2018 15:06:21 +0000
Message-ID: <41925.c396971554@nixpkgs.nixlore.dev>
In-Reply-To: <41925@nixpkgs.nixlore.dev>
References: <41925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41925#issuecomment-396971554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41925&attempt_id=543a98c6-9277-4057-b614-b1f854a3c538)

Attempted: yoshimi

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k0c0kks60fdnismml72d956yca922nv4-yoshimi-1.5.8.2
shrinking /nix/store/k0c0kks60fdnismml72d956yca922nv4-yoshimi-1.5.8.2/bin/yoshimi
shrinking /nix/store/k0c0kks60fdnismml72d956yca922nv4-yoshimi-1.5.8.2/lib/lv2/yoshimi.lv2/yoshimi_lv2.so
gzipping man pages under /nix/store/k0c0kks60fdnismml72d956yca922nv4-yoshimi-1.5.8.2/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0c0kks60fdnismml72d956yca922nv4-yoshimi-1.5.8.2/lib  /nix/store/k0c0kks60fdnismml72d956yca922nv4-yoshimi-1.5.8.2/bin
patching script interpreter paths in /nix/store/k0c0kks60fdnismml72d956yca922nv4-yoshimi-1.5.8.2
checking for references to /build in /nix/store/k0c0kks60fdnismml72d956yca922nv4-yoshimi-1.5.8.2...
```
