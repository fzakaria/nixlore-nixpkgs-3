From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobfuse: 1.0.1-RC-Preview -> 1.0.2
Date: Mon, 07 May 2018 09:46:33 +0000
Message-ID: <40079.c387015092@nixpkgs.nixlore.dev>
In-Reply-To: <40079@nixpkgs.nixlore.dev>
References: <40079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40079#issuecomment-387015092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40079&attempt_id=7b16d2db-37d2-42e6-9475-d8c55a1790e5)

Attempted: blobfuse

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/5w78vamknyjlwcz2nrs78p1km63yn2nw-blobfuse-1.0.2/bin/blobfuse
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5w78vamknyjlwcz2nrs78p1km63yn2nw-blobfuse-1.0.2
shrinking /nix/store/5w78vamknyjlwcz2nrs78p1km63yn2nw-blobfuse-1.0.2/bin/blobfuse
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5w78vamknyjlwcz2nrs78p1km63yn2nw-blobfuse-1.0.2/bin
patching script interpreter paths in /nix/store/5w78vamknyjlwcz2nrs78p1km63yn2nw-blobfuse-1.0.2
checking for references to /build in /nix/store/5w78vamknyjlwcz2nrs78p1km63yn2nw-blobfuse-1.0.2...
/nix/store/5w78vamknyjlwcz2nrs78p1km63yn2nw-blobfuse-1.0.2
```
