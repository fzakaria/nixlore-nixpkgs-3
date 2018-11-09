From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.10.29 -> 2018.11.07
Date: Fri, 09 Nov 2018 22:56:04 +0000
Message-ID: <50082.c437521255@nixpkgs.nixlore.dev>
In-Reply-To: <50082@nixpkgs.nixlore.dev>
References: <50082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50082#issuecomment-437521255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50082&attempt_id=71709c58-cc84-44a0-844a-563c8ee08fd1)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.11.7
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ks455kqhrl7n8asbygx5wg285p8nzp51-python3.6-youtube-dl-2018.11.07
gzipping man pages under /nix/store/ks455kqhrl7n8asbygx5wg285p8nzp51-python3.6-youtube-dl-2018.11.07/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ks455kqhrl7n8asbygx5wg285p8nzp51-python3.6-youtube-dl-2018.11.07/lib  /nix/store/ks455kqhrl7n8asbygx5wg285p8nzp51-python3.6-youtube-dl-2018.11.07/bin
patching script interpreter paths in /nix/store/ks455kqhrl7n8asbygx5wg285p8nzp51-python3.6-youtube-dl-2018.11.07
checking for references to /build in /nix/store/ks455kqhrl7n8asbygx5wg285p8nzp51-python3.6-youtube-dl-2018.11.07...
wrapping `/nix/store/ks455kqhrl7n8asbygx5wg285p8nzp51-python3.6-youtube-dl-2018.11.07/bin/youtube-dl'...
```
