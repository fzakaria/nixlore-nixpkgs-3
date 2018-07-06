From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: fix build w/musl using patch from upstream
Date: Fri, 06 Jul 2018 03:31:00 +0000
Message-ID: <43095.c402915346@nixpkgs.nixlore.dev>
In-Reply-To: <43095@nixpkgs.nixlore.dev>
References: <43095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43095#issuecomment-402915346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43095&attempt_id=e0d62b54-7451-4601-8838-6f5da4ded7aa)

Attempted: libndctl

Partial log (click to expand)
```
gzipping man pages under /nix/store/w34pi116n55g40gaf9dqyf32yv5hmi7z-libndctl-61.1-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w34pi116n55g40gaf9dqyf32yv5hmi7z-libndctl-61.1-man
checking for references to /build in /nix/store/w34pi116n55g40gaf9dqyf32yv5hmi7z-libndctl-61.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/w16plvdl33qh3hmz4p9sxsfbyz0a3vfk-libndctl-61.1-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w16plvdl33qh3hmz4p9sxsfbyz0a3vfk-libndctl-61.1-dev/lib
patching script interpreter paths in /nix/store/w16plvdl33qh3hmz4p9sxsfbyz0a3vfk-libndctl-61.1-dev
checking for references to /build in /nix/store/w16plvdl33qh3hmz4p9sxsfbyz0a3vfk-libndctl-61.1-dev...
/nix/store/gihnbh9mjwkb21h9128hw06nqkw4b7wz-libndctl-61.1
```
