From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Wed, 10 Oct 2018 19:57:54 +0000
Message-ID: <48173.c428709492@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-428709492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=92c62c4b-56fc-486a-ac7d-7f98cdd4e183)

Attempted: valgrind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/39svldj46i8v3ffj76asy36m9agnq26i-valgrind-3.14.0-man
gzipping man pages under /nix/store/39svldj46i8v3ffj76asy36m9agnq26i-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/39svldj46i8v3ffj76asy36m9agnq26i-valgrind-3.14.0-man
checking for references to /build in /nix/store/39svldj46i8v3ffj76asy36m9agnq26i-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/4i1pjs853x0i0sqis6d78plw8q78p36z-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/4i1pjs853x0i0sqis6d78plw8q78p36z-valgrind-3.14.0-doc
checking for references to /build in /nix/store/4i1pjs853x0i0sqis6d78plw8q78p36z-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/is0pk4aibbgq06c7blywma1qzwfjxgvp-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/is0pk4aibbgq06c7blywma1qzwfjxgvp-valgrind-3.14.0-debug
checking for references to /build in /nix/store/is0pk4aibbgq06c7blywma1qzwfjxgvp-valgrind-3.14.0-debug...
```
