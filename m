From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Tue, 23 Oct 2018 17:51:44 +0000
Message-ID: <48664.c432351125@nixpkgs.nixlore.dev>
In-Reply-To: <48664@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#issuecomment-432351125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48664&attempt_id=c9121b2b-eb1d-4dbd-9ae4-1175bbaad487)

Attempted: postgresql_11

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hqgw90f41q3acgdkjwqfdvfvhv6rfsil-postgresql-11.0-doc
/nix/store/q4xhgaya7ffi61b0a2skinhcylysgnmc-postgresql-11.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hqgw90f41q3acgdkjwqfdvfvhv6rfsil-postgresql-11.0-doc
checking for references to /build in /nix/store/hqgw90f41q3acgdkjwqfdvfvhv6rfsil-postgresql-11.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/csaaqlgln27b6jn3pxa2fjvl2a4nq7jd-postgresql-11.0-man
gzipping man pages under /nix/store/csaaqlgln27b6jn3pxa2fjvl2a4nq7jd-postgresql-11.0-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/csaaqlgln27b6jn3pxa2fjvl2a4nq7jd-postgresql-11.0-man
checking for references to /build in /nix/store/csaaqlgln27b6jn3pxa2fjvl2a4nq7jd-postgresql-11.0-man...
```
