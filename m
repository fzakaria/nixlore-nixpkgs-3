From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-pw-mgr: 2.3.2 -> 2.3.3
Date: Sat, 14 Jul 2018 18:59:16 +0000
Message-ID: <43533.c405043127@nixpkgs.nixlore.dev>
In-Reply-To: <43533@nixpkgs.nixlore.dev>
References: <43533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43533#issuecomment-405043127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43533&attempt_id=956117fe-8de6-4d72-bf7a-123154aaf56d)

Attempted: gnu-pw-mgr

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8d4x8lzp51vih1skpd8wc6hnd0g0qsg8-gnu-pw-mgr-2.3.3
shrinking /nix/store/8d4x8lzp51vih1skpd8wc6hnd0g0qsg8-gnu-pw-mgr-2.3.3/bin/sort-pw-cfg
shrinking /nix/store/8d4x8lzp51vih1skpd8wc6hnd0g0qsg8-gnu-pw-mgr-2.3.3/bin/gnu-pw-mgr
gzipping man pages under /nix/store/8d4x8lzp51vih1skpd8wc6hnd0g0qsg8-gnu-pw-mgr-2.3.3/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8d4x8lzp51vih1skpd8wc6hnd0g0qsg8-gnu-pw-mgr-2.3.3/bin
patching script interpreter paths in /nix/store/8d4x8lzp51vih1skpd8wc6hnd0g0qsg8-gnu-pw-mgr-2.3.3
checking for references to /build in /nix/store/8d4x8lzp51vih1skpd8wc6hnd0g0qsg8-gnu-pw-mgr-2.3.3...
/nix/store/8d4x8lzp51vih1skpd8wc6hnd0g0qsg8-gnu-pw-mgr-2.3.3
```
