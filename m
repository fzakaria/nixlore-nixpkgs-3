From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.34 -> 5.35
Date: Fri, 19 Oct 2018 15:01:04 +0000
Message-ID: <48713.c431393143@nixpkgs.nixlore.dev>
In-Reply-To: <48713@nixpkgs.nixlore.dev>
References: <48713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48713#issuecomment-431393143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48713&attempt_id=193f9deb-1f94-4998-b197-f219a4c9c486)

Attempted: file

Partial log (click to expand)
```
make[1]: Leaving directory '/build/file-5.35'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jcxm7801gc5dr847zgs1j9bj4irn071r-file-5.35
shrinking /nix/store/jcxm7801gc5dr847zgs1j9bj4irn071r-file-5.35/bin/file
shrinking /nix/store/jcxm7801gc5dr847zgs1j9bj4irn071r-file-5.35/lib/libmagic.so.1.0.0
gzipping man pages under /nix/store/jcxm7801gc5dr847zgs1j9bj4irn071r-file-5.35/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jcxm7801gc5dr847zgs1j9bj4irn071r-file-5.35/lib  /nix/store/jcxm7801gc5dr847zgs1j9bj4irn071r-file-5.35/bin
patching script interpreter paths in /nix/store/jcxm7801gc5dr847zgs1j9bj4irn071r-file-5.35
checking for references to /build in /nix/store/jcxm7801gc5dr847zgs1j9bj4irn071r-file-5.35...
```
