From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfpc: 4.1.1 -> 4.1.2
Date: Fri, 11 May 2018 09:15:42 +0000
Message-ID: <40330.c388309177@nixpkgs.nixlore.dev>
In-Reply-To: <40330@nixpkgs.nixlore.dev>
References: <40330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40330#issuecomment-388309177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40330&attempt_id=f0cf91e9-bc5a-4030-83cd-ba3bf5cba31a)

Attempted: pdfpc

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5mwaxcqfbb807ywds98xl27rrwb51nv1-pdfpc-4.1.2
shrinking /nix/store/5mwaxcqfbb807ywds98xl27rrwb51nv1-pdfpc-4.1.2/bin/.pdfpc-wrapped
gzipping man pages under /nix/store/5mwaxcqfbb807ywds98xl27rrwb51nv1-pdfpc-4.1.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5mwaxcqfbb807ywds98xl27rrwb51nv1-pdfpc-4.1.2/bin
patching script interpreter paths in /nix/store/5mwaxcqfbb807ywds98xl27rrwb51nv1-pdfpc-4.1.2
checking for references to /build in /nix/store/5mwaxcqfbb807ywds98xl27rrwb51nv1-pdfpc-4.1.2...
/nix/store/5mwaxcqfbb807ywds98xl27rrwb51nv1-pdfpc-4.1.2
```
