From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-audit: init at 0.1
Date: Sun, 03 Jun 2018 13:05:27 +0000
Message-ID: <41370.c394161116@nixpkgs.nixlore.dev>
In-Reply-To: <41370@nixpkgs.nixlore.dev>
References: <41370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41370#issuecomment-394161116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41370&attempt_id=6c2c1578-239b-4e07-8da4-cfada04dbd7f)

Attempted: passExtensions.pass-audit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h8birc2axij868daa1ns9y0j1psl6lf1-pass-audit-0.1
gzipping man pages under /nix/store/h8birc2axij868daa1ns9y0j1psl6lf1-pass-audit-0.1/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8birc2axij868daa1ns9y0j1psl6lf1-pass-audit-0.1/lib
patching script interpreter paths in /nix/store/h8birc2axij868daa1ns9y0j1psl6lf1-pass-audit-0.1
/nix/store/h8birc2axij868daa1ns9y0j1psl6lf1-pass-audit-0.1/lib/password-store/audit/audit.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/1w2223yyj514dipdbfj07mw15yiar9bx-python3-3.6.5-env/bin/python3"
/nix/store/h8birc2axij868daa1ns9y0j1psl6lf1-pass-audit-0.1/lib/password-store/extensions/audit.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/h8birc2axij868daa1ns9y0j1psl6lf1-pass-audit-0.1...
/nix/store/h8birc2axij868daa1ns9y0j1psl6lf1-pass-audit-0.1
```
