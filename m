From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.7.6 -> 1.7.7
Date: Sun, 01 Apr 2018 00:00:32 +0000
Message-ID: <38269.c377732108@nixpkgs.nixlore.dev>
In-Reply-To: <38269@nixpkgs.nixlore.dev>
References: <38269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38269#issuecomment-377732108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38269&attempt_id=d8516772-83e2-48ce-bcaf-816503bfa555)

Attempted: alembic

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1inb8hlzsjmgjnid6j4ry1q652k3v5di-alembic-1.7.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1inb8hlzsjmgjnid6j4ry1q652k3v5di-alembic-1.7.7
checking for references to /build in /nix/store/1inb8hlzsjmgjnid6j4ry1q652k3v5di-alembic-1.7.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/jqp8j4ybvwd331xkccgh26p35k8y2l7q-alembic-1.7.7-lib
shrinking /nix/store/jqp8j4ybvwd331xkccgh26p35k8y2l7q-alembic-1.7.7-lib/lib/libAlembic.so.1.7.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqp8j4ybvwd331xkccgh26p35k8y2l7q-alembic-1.7.7-lib/lib
patching script interpreter paths in /nix/store/jqp8j4ybvwd331xkccgh26p35k8y2l7q-alembic-1.7.7-lib
checking for references to /build in /nix/store/jqp8j4ybvwd331xkccgh26p35k8y2l7q-alembic-1.7.7-lib...
```
