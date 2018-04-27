From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.15.0 -> 5.16.0
Date: Fri, 27 Apr 2018 19:53:28 +0000
Message-ID: <39601.c385076862@nixpkgs.nixlore.dev>
In-Reply-To: <39601@nixpkgs.nixlore.dev>
References: <39601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39601#issuecomment-385076862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39601&attempt_id=497d7891-3b23-4947-8933-c05e8b555009)

Attempted: insomnia

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/v90v2kmq96nxyn1740j2gqvw1nia6hz4-insomnia-5.16.0
shrinking /nix/store/v90v2kmq96nxyn1740j2gqvw1nia6hz4-insomnia-5.16.0/share/insomnia/insomnia
shrinking /nix/store/v90v2kmq96nxyn1740j2gqvw1nia6hz4-insomnia-5.16.0/lib/libnode.so
shrinking /nix/store/v90v2kmq96nxyn1740j2gqvw1nia6hz4-insomnia-5.16.0/lib/libffmpeg.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v90v2kmq96nxyn1740j2gqvw1nia6hz4-insomnia-5.16.0/lib  /nix/store/v90v2kmq96nxyn1740j2gqvw1nia6hz4-insomnia-5.16.0/bin
patching script interpreter paths in /nix/store/v90v2kmq96nxyn1740j2gqvw1nia6hz4-insomnia-5.16.0
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/v90v2kmq96nxyn1740j2gqvw1nia6hz4-insomnia-5.16.0...
/nix/store/v90v2kmq96nxyn1740j2gqvw1nia6hz4-insomnia-5.16.0
```
