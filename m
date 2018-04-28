From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Sat, 28 Apr 2018 00:52:29 +0000
Message-ID: <39634.c385127005@nixpkgs.nixlore.dev>
In-Reply-To: <39634@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#issuecomment-385127005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39634&attempt_id=a665329c-5fe8-44f9-b413-ab97f81e6440)

Attempted: libressl, netcat-gnu

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/dvr9kshjpk52v5lc0pc46d4mfg08vfhr-libressl-2.5.5/lib
patching script interpreter paths in /nix/store/dvr9kshjpk52v5lc0pc46d4mfg08vfhr-libressl-2.5.5
checking for references to /build in /nix/store/dvr9kshjpk52v5lc0pc46d4mfg08vfhr-libressl-2.5.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/bdspxs778gqj3zwd897kmcasb5hfhbrq-libressl-2.5.5-man
gzipping man pages under /nix/store/bdspxs778gqj3zwd897kmcasb5hfhbrq-libressl-2.5.5-man/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bdspxs778gqj3zwd897kmcasb5hfhbrq-libressl-2.5.5-man
checking for references to /build in /nix/store/bdspxs778gqj3zwd897kmcasb5hfhbrq-libressl-2.5.5-man...
/nix/store/w502vgdw0xvvlaqx7a7829a9znjhwx25-libressl-2.5.5-bin
/nix/store/4688g72pxm23drwza5paqikyqihkvfff-netcat-gnu-0.7.1
```
