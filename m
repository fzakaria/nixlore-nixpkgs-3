From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs-tools: 1.10.0 -> 1.11.0
Date: Wed, 18 Jul 2018 11:46:52 +0000
Message-ID: <43715.c405903221@nixpkgs.nixlore.dev>
In-Reply-To: <43715@nixpkgs.nixlore.dev>
References: <43715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43715#issuecomment-405903221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43715&attempt_id=5baaa43e-3f82-40e0-bd8d-0cc799403ba6)

Attempted: f2fs-tools

Partial log (click to expand)
```
shrinking /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0/sbin/mkfs.f2fs
shrinking /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0/lib/libf2fs_format.so.4.0.0
shrinking /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0/lib/libf2fs.so.5.0.0
gzipping man pages under /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0/lib  /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0/sbin
patching script interpreter paths in /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0
checking for references to /build in /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0...
moving /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0/sbin/* to /nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0/bin
/nix/store/859fh1r8ka2cy6l3xqahhqpr31cxmbnw-f2fs-tools-1.11.0
```
