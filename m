From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbv: init at 1.0b
Date: Mon, 08 Oct 2018 09:33:09 +0000
Message-ID: <48037.c427772767@nixpkgs.nixlore.dev>
In-Reply-To: <48037@nixpkgs.nixlore.dev>
References: <48037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48037#issuecomment-427772767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48037&attempt_id=8acaa2c1-a54c-4f8b-9c6b-c5e1f5639f08)

Attempted: fbv

Partial log (click to expand)
```
gzip -9c fbv.1 > /nix/store/z9jn88izqyb455imxzjrzqj6rjrr492l-fbv-1.0b/man/man1/fbv.1.gz
post-installation fixup
moving /nix/store/z9jn88izqyb455imxzjrzqj6rjrr492l-fbv-1.0b/man to /nix/store/z9jn88izqyb455imxzjrzqj6rjrr492l-fbv-1.0b/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/z9jn88izqyb455imxzjrzqj6rjrr492l-fbv-1.0b
shrinking /nix/store/z9jn88izqyb455imxzjrzqj6rjrr492l-fbv-1.0b/bin/fbv
gzipping man pages under /nix/store/z9jn88izqyb455imxzjrzqj6rjrr492l-fbv-1.0b/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z9jn88izqyb455imxzjrzqj6rjrr492l-fbv-1.0b/bin
patching script interpreter paths in /nix/store/z9jn88izqyb455imxzjrzqj6rjrr492l-fbv-1.0b
checking for references to /build in /nix/store/z9jn88izqyb455imxzjrzqj6rjrr492l-fbv-1.0b...
```
