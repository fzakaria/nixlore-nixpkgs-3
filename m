From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: add wrapper to find librsvg
Date: Sun, 06 May 2018 22:00:13 +0000
Message-ID: <40050.c386919819@nixpkgs.nixlore.dev>
In-Reply-To: <40050@nixpkgs.nixlore.dev>
References: <40050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40050#issuecomment-386919819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40050&attempt_id=20b0da48-fe38-464d-a40f-5b4584480545)

Attempted: dunst

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/czjpa0yyyxqxgrlq5z90z8zv738aar7l-dunst-1.3.1/lib  /nix/store/czjpa0yyyxqxgrlq5z90z8zv738aar7l-dunst-1.3.1/bin
patching script interpreter paths in /nix/store/czjpa0yyyxqxgrlq5z90z8zv738aar7l-dunst-1.3.1
checking for references to /build in /nix/store/czjpa0yyyxqxgrlq5z90z8zv738aar7l-dunst-1.3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/ppqgvmnngfwmk4zbl5d03w9nvfjhl8w1-dunst-1.3.1-man
gzipping man pages under /nix/store/ppqgvmnngfwmk4zbl5d03w9nvfjhl8w1-dunst-1.3.1-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ppqgvmnngfwmk4zbl5d03w9nvfjhl8w1-dunst-1.3.1-man
checking for references to /build in /nix/store/ppqgvmnngfwmk4zbl5d03w9nvfjhl8w1-dunst-1.3.1-man...
/nix/store/czjpa0yyyxqxgrlq5z90z8zv738aar7l-dunst-1.3.1
```
