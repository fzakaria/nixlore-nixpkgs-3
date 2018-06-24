From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018.1 -> 2018.2
Date: Sun, 24 Jun 2018 08:07:13 +0000
Message-ID: <42504.c399738041@nixpkgs.nixlore.dev>
In-Reply-To: <42504@nixpkgs.nixlore.dev>
References: <42504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42504#issuecomment-399738041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42504&attempt_id=14a93d9b-cd9d-4b93-81e5-37df5bf4508a)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/3v5yxl3r4q99q1j9szpx09z5lkfbdj4q-gromacs-2018.2/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3v5yxl3r4q99q1j9szpx09z5lkfbdj4q-gromacs-2018.2
shrinking /nix/store/3v5yxl3r4q99q1j9szpx09z5lkfbdj4q-gromacs-2018.2/lib/libgromacs.so.3.2.0
shrinking /nix/store/3v5yxl3r4q99q1j9szpx09z5lkfbdj4q-gromacs-2018.2/bin/gmx
gzipping man pages under /nix/store/3v5yxl3r4q99q1j9szpx09z5lkfbdj4q-gromacs-2018.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3v5yxl3r4q99q1j9szpx09z5lkfbdj4q-gromacs-2018.2/lib  /nix/store/3v5yxl3r4q99q1j9szpx09z5lkfbdj4q-gromacs-2018.2/bin
patching script interpreter paths in /nix/store/3v5yxl3r4q99q1j9szpx09z5lkfbdj4q-gromacs-2018.2
checking for references to /build in /nix/store/3v5yxl3r4q99q1j9szpx09z5lkfbdj4q-gromacs-2018.2...
```
