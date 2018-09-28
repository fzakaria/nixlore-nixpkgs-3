From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcb: 1.13 -> 1.13.1
Date: Fri, 28 Sep 2018 08:05:50 +0000
Message-ID: <47450.c425356584@nixpkgs.nixlore.dev>
In-Reply-To: <47450@nixpkgs.nixlore.dev>
References: <47450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47450#issuecomment-425356584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47450&attempt_id=43d6a6d1-9f65-4f80-a2a2-3285c47165c6)

Attempted: xorg.libxcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1r39w2y5h30m7bsgickimrx4fi9gp6i5-libxcb-1.13.1-man
gzipping man pages under /nix/store/1r39w2y5h30m7bsgickimrx4fi9gp6i5-libxcb-1.13.1-man/share/man/
strip is /nix/store/jb0899vnh5m3h0rzxnmljh8kh9d5kk4w-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1r39w2y5h30m7bsgickimrx4fi9gp6i5-libxcb-1.13.1-man
checking for references to /build in /nix/store/1r39w2y5h30m7bsgickimrx4fi9gp6i5-libxcb-1.13.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/1jvbh4fa0vx6ii01wn2piygimpmk4wz8-libxcb-1.13.1-doc
strip is /nix/store/jb0899vnh5m3h0rzxnmljh8kh9d5kk4w-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1jvbh4fa0vx6ii01wn2piygimpmk4wz8-libxcb-1.13.1-doc
checking for references to /build in /nix/store/1jvbh4fa0vx6ii01wn2piygimpmk4wz8-libxcb-1.13.1-doc...
/nix/store/4626m672c7f9gkn5zhxxh9admj5sr1zf-libxcb-1.13.1
```
