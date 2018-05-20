From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slib: 3b2 -> 3b5
Date: Sun, 20 May 2018 01:36:26 +0000
Message-ID: <40769.c390451267@nixpkgs.nixlore.dev>
In-Reply-To: <40769@nixpkgs.nixlore.dev>
References: <40769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40769#issuecomment-390451267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40769&attempt_id=74d54a37-bc37-41de-8e3b-a319cca18291)

Attempted: slibGuile

Partial log (click to expand)
```
scheme48: not found
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9b1gfrs4x4rflhsqdv10d2syi18rz2md-slib-3b5
gzipping man pages under /nix/store/9b1gfrs4x4rflhsqdv10d2syi18rz2md-slib-3b5/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9b1gfrs4x4rflhsqdv10d2syi18rz2md-slib-3b5/lib  /nix/store/9b1gfrs4x4rflhsqdv10d2syi18rz2md-slib-3b5/bin
patching script interpreter paths in /nix/store/9b1gfrs4x4rflhsqdv10d2syi18rz2md-slib-3b5
/nix/store/9b1gfrs4x4rflhsqdv10d2syi18rz2md-slib-3b5/bin/slib: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9b1gfrs4x4rflhsqdv10d2syi18rz2md-slib-3b5...
/nix/store/9b1gfrs4x4rflhsqdv10d2syi18rz2md-slib-3b5
```
