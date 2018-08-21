From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 7.0.0 -> 7.1.0
Date: Tue, 21 Aug 2018 08:49:28 +0000
Message-ID: <45422.c414600244@nixpkgs.nixlore.dev>
In-Reply-To: <45422@nixpkgs.nixlore.dev>
References: <45422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45422#issuecomment-414600244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45422&attempt_id=badabfbc-f745-4874-afe1-e879ab5e94ab)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/ljhpcf16g3jyjziyv1mj95n7x0cqd15m-fd-7.1.0/man to /nix/store/ljhpcf16g3jyjziyv1mj95n7x0cqd15m-fd-7.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/ljhpcf16g3jyjziyv1mj95n7x0cqd15m-fd-7.1.0
shrinking /nix/store/ljhpcf16g3jyjziyv1mj95n7x0cqd15m-fd-7.1.0/bin/fd
gzipping man pages under /nix/store/ljhpcf16g3jyjziyv1mj95n7x0cqd15m-fd-7.1.0/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ljhpcf16g3jyjziyv1mj95n7x0cqd15m-fd-7.1.0/bin
patching script interpreter paths in /nix/store/ljhpcf16g3jyjziyv1mj95n7x0cqd15m-fd-7.1.0
checking for references to /build in /nix/store/ljhpcf16g3jyjziyv1mj95n7x0cqd15m-fd-7.1.0...
/nix/store/ljhpcf16g3jyjziyv1mj95n7x0cqd15m-fd-7.1.0
```
