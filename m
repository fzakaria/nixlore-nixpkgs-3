From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pstoedit: 3.70 -> 3.71
Date: Tue, 17 Apr 2018 04:53:16 +0000
Message-ID: <39040.c381840608@nixpkgs.nixlore.dev>
In-Reply-To: <39040@nixpkgs.nixlore.dev>
References: <39040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39040#issuecomment-381840608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39040&attempt_id=540552f2-d46c-49ec-8404-f553f0bf126c)

Attempted: pstoedit

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/3lll9l623hg5na4xvb9vbhksq1jp04ax-pstoedit-3.71
stripping (with command strip and flags -S) in /nix/store/3lll9l623hg5na4xvb9vbhksq1jp04ax-pstoedit-3.71/lib  /nix/store/3lll9l623hg5na4xvb9vbhksq1jp04ax-pstoedit-3.71/bin
patching script interpreter paths in /nix/store/3lll9l623hg5na4xvb9vbhksq1jp04ax-pstoedit-3.71
checking for references to /build in /nix/store/3lll9l623hg5na4xvb9vbhksq1jp04ax-pstoedit-3.71...
shrinking RPATHs of ELF executables and libraries in /nix/store/p91vpbr99i5ln04clsvwlwzgj1kkn1rz-pstoedit-3.71-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p91vpbr99i5ln04clsvwlwzgj1kkn1rz-pstoedit-3.71-dev/lib
patching script interpreter paths in /nix/store/p91vpbr99i5ln04clsvwlwzgj1kkn1rz-pstoedit-3.71-dev
checking for references to /build in /nix/store/p91vpbr99i5ln04clsvwlwzgj1kkn1rz-pstoedit-3.71-dev...
```
