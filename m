From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 1.10.4 -> 1.10.5
Date: Wed, 03 Oct 2018 21:47:08 +0000
Message-ID: <47819.c426815000@nixpkgs.nixlore.dev>
In-Reply-To: <47819@nixpkgs.nixlore.dev>
References: <47819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47819#issuecomment-426815000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47819&attempt_id=34b34e73-57c8-4701-a11b-7363c128e8b1)

Attempted: duo-unix

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5
shrinking /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5/sbin/login_duo
/nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5
shrinking /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5/lib/security/pam_duo.so
gzipping man pages under /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5/lib  /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5/sbin
patching script interpreter paths in /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5
checking for references to /build in /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5...
moving /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5/sbin/* to /nix/store/9fjhck039cwwhiq5wb6yl2qssw8ylpzv-duo-unix-1.10.5/bin
```
