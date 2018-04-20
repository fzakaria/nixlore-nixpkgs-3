From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.libpinyin: 1.9.3 -> 1.10.0
Date: Fri, 20 Apr 2018 12:08:57 +0000
Message-ID: <39231.c383075850@nixpkgs.nixlore.dev>
In-Reply-To: <39231@nixpkgs.nixlore.dev>
References: <39231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39231#issuecomment-383075850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39231&attempt_id=04ea013a-4609-4b7d-a09e-1f6f3de19774)

Attempted: ibus-engines.libpinyin

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8bm2z09pd6nr8isz7c9gpm35x33n3vqs-ibus-libpinyin-1.10.0
shrinking /nix/store/8bm2z09pd6nr8isz7c9gpm35x33n3vqs-ibus-libpinyin-1.10.0/libexec/ibus-engine-libpinyin
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8bm2z09pd6nr8isz7c9gpm35x33n3vqs-ibus-libpinyin-1.10.0/libexec
patching script interpreter paths in /nix/store/8bm2z09pd6nr8isz7c9gpm35x33n3vqs-ibus-libpinyin-1.10.0
/nix/store/8bm2z09pd6nr8isz7c9gpm35x33n3vqs-ibus-libpinyin-1.10.0/libexec/ibus-setup-libpinyin: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/8bm2z09pd6nr8isz7c9gpm35x33n3vqs-ibus-libpinyin-1.10.0...
/nix/store/8bm2z09pd6nr8isz7c9gpm35x33n3vqs-ibus-libpinyin-1.10.0
```
