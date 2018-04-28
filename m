From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Sat, 28 Apr 2018 00:52:21 +0000
Message-ID: <39634.c385126996@nixpkgs.nixlore.dev>
In-Reply-To: <39634@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#issuecomment-385126996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39634&attempt_id=798ba664-312c-4882-8501-c9e101a211e8)

Attempted: libressl, netcat-gnu

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/fsp9c5fazv7k8nxsvcqm74hgxbn3k4rj-libressl-2.5.5/lib
patching script interpreter paths in /nix/store/fsp9c5fazv7k8nxsvcqm74hgxbn3k4rj-libressl-2.5.5
checking for references to /build in /nix/store/fsp9c5fazv7k8nxsvcqm74hgxbn3k4rj-libressl-2.5.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/xfw7f4y869q0c3frzr4chbccm4w8hph0-libressl-2.5.5-man
gzipping man pages under /nix/store/xfw7f4y869q0c3frzr4chbccm4w8hph0-libressl-2.5.5-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xfw7f4y869q0c3frzr4chbccm4w8hph0-libressl-2.5.5-man
checking for references to /build in /nix/store/xfw7f4y869q0c3frzr4chbccm4w8hph0-libressl-2.5.5-man...
/nix/store/cnnm8az8knygq84z1swvgirq7ngx6lk3-libressl-2.5.5-bin
/nix/store/v8xvjqcj8mavgnv1ir79gix09xwwv91n-netcat-gnu-0.7.1
```
