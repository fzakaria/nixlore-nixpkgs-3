From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Sun, 21 Oct 2018 15:43:56 +0000
Message-ID: <48664.c431679437@nixpkgs.nixlore.dev>
In-Reply-To: <48664@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#issuecomment-431679437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48664&attempt_id=48824d80-fde2-4723-b530-0b82e7c4dfd9)

Attempted: postgresql10, postgresql11

Partial log (click to expand)
```
checking for references to /build in /nix/store/99zvzgjb26jsygk9jbbz0z2470cykcvb-postgresql-11.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/hqgw90f41q3acgdkjwqfdvfvhv6rfsil-postgresql-11.0-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hqgw90f41q3acgdkjwqfdvfvhv6rfsil-postgresql-11.0-doc
checking for references to /build in /nix/store/hqgw90f41q3acgdkjwqfdvfvhv6rfsil-postgresql-11.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/csaaqlgln27b6jn3pxa2fjvl2a4nq7jd-postgresql-11.0-man
gzipping man pages under /nix/store/csaaqlgln27b6jn3pxa2fjvl2a4nq7jd-postgresql-11.0-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/csaaqlgln27b6jn3pxa2fjvl2a4nq7jd-postgresql-11.0-man
checking for references to /build in /nix/store/csaaqlgln27b6jn3pxa2fjvl2a4nq7jd-postgresql-11.0-man...
```
