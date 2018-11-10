From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aha: 0.4.10.6 -> 0.5
Date: Sat, 10 Nov 2018 14:09:33 +0000
Message-ID: <50172.c437586434@nixpkgs.nixlore.dev>
In-Reply-To: <50172@nixpkgs.nixlore.dev>
References: <50172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50172#issuecomment-437586434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50172&attempt_id=c29d42f7-a875-4060-a26f-ac2c634e670a)

Attempted: aha

Partial log (click to expand)
```
install -m 644 aha.1 /nix/store/wikk0dday04v785q6j7m6bz4n55ip1wv-aha-0.5/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wikk0dday04v785q6j7m6bz4n55ip1wv-aha-0.5
shrinking /nix/store/wikk0dday04v785q6j7m6bz4n55ip1wv-aha-0.5/bin/aha
gzipping man pages under /nix/store/wikk0dday04v785q6j7m6bz4n55ip1wv-aha-0.5/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wikk0dday04v785q6j7m6bz4n55ip1wv-aha-0.5/bin
patching script interpreter paths in /nix/store/wikk0dday04v785q6j7m6bz4n55ip1wv-aha-0.5
checking for references to /build in /nix/store/wikk0dday04v785q6j7m6bz4n55ip1wv-aha-0.5...
/nix/store/wikk0dday04v785q6j7m6bz4n55ip1wv-aha-0.5
```
