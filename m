From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs-tools: 1.9.0 -> 1.10.0
Date: Fri, 29 Jun 2018 03:41:45 +0000
Message-ID: <42751.c401238457@nixpkgs.nixlore.dev>
In-Reply-To: <42751@nixpkgs.nixlore.dev>
References: <42751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42751#issuecomment-401238457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42751&attempt_id=5e8a9334-0464-4dc1-b49d-b302693e5975)

Attempted: f2fs-tools

Partial log (click to expand)
```
shrinking /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0/sbin/mkfs.f2fs
shrinking /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0/lib/libf2fs_format.so.3.0.0
shrinking /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0/lib/libf2fs.so.4.0.0
gzipping man pages under /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0/lib  /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0/sbin
patching script interpreter paths in /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0
checking for references to /build in /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0...
moving /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0/sbin/* to /nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0/bin
/nix/store/pydqb0ixp1sidd3g54zymxsrhsnkmps7-f2fs-tools-1.10.0
```
