From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.19 -> 4.20
Date: Fri, 07 Sep 2018 09:37:13 +0000
Message-ID: <46227.c419383119@nixpkgs.nixlore.dev>
In-Reply-To: <46227@nixpkgs.nixlore.dev>
References: <46227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46227#issuecomment-419383119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46227&attempt_id=93043297-db67-45b9-9d72-7f9e97ab5174)

Attempted: nspr

Partial log (click to expand)
```
shrinking /nix/store/lyn78f5728737mbb0ja5vn9zp6195knh-nspr-4.20/lib/libnspr4.so
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lyn78f5728737mbb0ja5vn9zp6195knh-nspr-4.20/lib
patching script interpreter paths in /nix/store/lyn78f5728737mbb0ja5vn9zp6195knh-nspr-4.20
checking for references to /build in /nix/store/lyn78f5728737mbb0ja5vn9zp6195knh-nspr-4.20...
shrinking RPATHs of ELF executables and libraries in /nix/store/z0671zyf74lhfd9cs2jh6y1wzhqb12av-nspr-4.20-dev
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z0671zyf74lhfd9cs2jh6y1wzhqb12av-nspr-4.20-dev/lib  /nix/store/z0671zyf74lhfd9cs2jh6y1wzhqb12av-nspr-4.20-dev/bin
patching script interpreter paths in /nix/store/z0671zyf74lhfd9cs2jh6y1wzhqb12av-nspr-4.20-dev
checking for references to /build in /nix/store/z0671zyf74lhfd9cs2jh6y1wzhqb12av-nspr-4.20-dev...
```
