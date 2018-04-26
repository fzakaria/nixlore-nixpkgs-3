From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 2.1.8 -> 2.1.9
Date: Thu, 26 Apr 2018 06:25:47 +0000
Message-ID: <39525.c384527505@nixpkgs.nixlore.dev>
In-Reply-To: <39525@nixpkgs.nixlore.dev>
References: <39525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39525#issuecomment-384527505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39525&attempt_id=0d77a458-900f-49c6-906c-dd3ba18ed413)

Attempted: radicale

Partial log (click to expand)
```
Successfully installed Radicale-2.1.9
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gzbbyz1jiqk9r6f1blxa6k09pjwz5ma3-radicale-2.1.9
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzbbyz1jiqk9r6f1blxa6k09pjwz5ma3-radicale-2.1.9/lib  /nix/store/gzbbyz1jiqk9r6f1blxa6k09pjwz5ma3-radicale-2.1.9/bin
patching script interpreter paths in /nix/store/gzbbyz1jiqk9r6f1blxa6k09pjwz5ma3-radicale-2.1.9
checking for references to /build in /nix/store/gzbbyz1jiqk9r6f1blxa6k09pjwz5ma3-radicale-2.1.9...
wrapping `/nix/store/gzbbyz1jiqk9r6f1blxa6k09pjwz5ma3-radicale-2.1.9/bin/radicale'...
/nix/store/gzbbyz1jiqk9r6f1blxa6k09pjwz5ma3-radicale-2.1.9
```
