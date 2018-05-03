From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.3.1 -> 0.4.0
Date: Thu, 03 May 2018 23:16:21 +0000
Message-ID: <39952.c386464678@nixpkgs.nixlore.dev>
In-Reply-To: <39952@nixpkgs.nixlore.dev>
References: <39952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39952#issuecomment-386464678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39952&attempt_id=4ab9b47c-b933-4cea-a20b-200f2145a545)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qzd3dpl870py1drk9rp71p67km0pq41i-nheko-0.4.0
shrinking /nix/store/qzd3dpl870py1drk9rp71p67km0pq41i-nheko-0.4.0/bin/nheko
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qzd3dpl870py1drk9rp71p67km0pq41i-nheko-0.4.0/bin
patching script interpreter paths in /nix/store/qzd3dpl870py1drk9rp71p67km0pq41i-nheko-0.4.0
checking for references to /build in /nix/store/qzd3dpl870py1drk9rp71p67km0pq41i-nheko-0.4.0...
postPatchMkspecs
/nix/store/qzd3dpl870py1drk9rp71p67km0pq41i-nheko-0.4.0
```
