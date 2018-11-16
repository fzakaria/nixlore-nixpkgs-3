From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixnote2: fix window icon and themes
Date: Fri, 16 Nov 2018 09:24:35 +0000
Message-ID: <50404.c439332872@nixpkgs.nixlore.dev>
In-Reply-To: <50404@nixpkgs.nixlore.dev>
References: <50404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50404#issuecomment-439332872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50404&attempt_id=cdc6b622-ddcb-4b00-994a-a04a892b9615)

Attempted: nixnote2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rl0wwb6anghj85a0qz05vxvcsg3sxipp-nixnote2-2.0.2
shrinking /nix/store/rl0wwb6anghj85a0qz05vxvcsg3sxipp-nixnote2-2.0.2/bin/nixnote2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rl0wwb6anghj85a0qz05vxvcsg3sxipp-nixnote2-2.0.2/bin
patching script interpreter paths in /nix/store/rl0wwb6anghj85a0qz05vxvcsg3sxipp-nixnote2-2.0.2
checking for references to /build in /nix/store/rl0wwb6anghj85a0qz05vxvcsg3sxipp-nixnote2-2.0.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/rl0wwb6anghj85a0qz05vxvcsg3sxipp-nixnote2-2.0.2
```
