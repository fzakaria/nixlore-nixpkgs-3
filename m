From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-pw-mgr: init 2.3.2
Date: Fri, 06 Jul 2018 11:41:36 +0000
Message-ID: <43100.c403009825@nixpkgs.nixlore.dev>
In-Reply-To: <43100@nixpkgs.nixlore.dev>
References: <43100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43100#issuecomment-403009825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43100&attempt_id=c7d83fbc-76cf-445c-b784-962f7091ebbc)

Attempted: gnu-pw-mgr

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/53h1gd8i9j5a839qvjk96cflw3lsyb3x-gnu-pw-mgr-2.3.2
shrinking /nix/store/53h1gd8i9j5a839qvjk96cflw3lsyb3x-gnu-pw-mgr-2.3.2/bin/sort-pw-cfg
shrinking /nix/store/53h1gd8i9j5a839qvjk96cflw3lsyb3x-gnu-pw-mgr-2.3.2/bin/gnu-pw-mgr
gzipping man pages under /nix/store/53h1gd8i9j5a839qvjk96cflw3lsyb3x-gnu-pw-mgr-2.3.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/53h1gd8i9j5a839qvjk96cflw3lsyb3x-gnu-pw-mgr-2.3.2/bin
patching script interpreter paths in /nix/store/53h1gd8i9j5a839qvjk96cflw3lsyb3x-gnu-pw-mgr-2.3.2
checking for references to /build in /nix/store/53h1gd8i9j5a839qvjk96cflw3lsyb3x-gnu-pw-mgr-2.3.2...
/nix/store/53h1gd8i9j5a839qvjk96cflw3lsyb3x-gnu-pw-mgr-2.3.2
```
