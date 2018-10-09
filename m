From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex: grab simple upstream patch so it reports the right version
Date: Tue, 09 Oct 2018 00:59:30 +0000
Message-ID: <48088.c428025173@nixpkgs.nixlore.dev>
In-Reply-To: <48088@nixpkgs.nixlore.dev>
References: <48088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48088#issuecomment-428025173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48088&attempt_id=d48222e3-818d-4698-8bb7-9d2f2daf2d21)

Attempted: dex

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/qf01gcylgdgxnqhy0q6jfnznjaaxlkyj-dex-0.8.0/man to /nix/store/qf01gcylgdgxnqhy0q6jfnznjaaxlkyj-dex-0.8.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/qf01gcylgdgxnqhy0q6jfnznjaaxlkyj-dex-0.8.0
gzipping man pages under /nix/store/qf01gcylgdgxnqhy0q6jfnznjaaxlkyj-dex-0.8.0/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qf01gcylgdgxnqhy0q6jfnznjaaxlkyj-dex-0.8.0/bin
patching script interpreter paths in /nix/store/qf01gcylgdgxnqhy0q6jfnznjaaxlkyj-dex-0.8.0
/nix/store/qf01gcylgdgxnqhy0q6jfnznjaaxlkyj-dex-0.8.0/bin/dex: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/0cymph4p1781g26ihhldnz74wzi0m2y0-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/qf01gcylgdgxnqhy0q6jfnznjaaxlkyj-dex-0.8.0...
/nix/store/qf01gcylgdgxnqhy0q6jfnznjaaxlkyj-dex-0.8.0
```
