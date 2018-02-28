From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 4.2.0 -> 4.2.1
Date: Wed, 28 Feb 2018 23:46:56 +0000
Message-ID: <36126.c369423741@nixpkgs.nixlore.dev>
In-Reply-To: <36126@nixpkgs.nixlore.dev>
References: <36126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36126#issuecomment-369423741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36126&attempt_id=87cf604d-df4c-41c6-8241-dd466941e3f1)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/f8wbqvhbj0k0qgbj9gqqfr1976xzvq99-gawk-4.2.1/lib  /nix/store/f8wbqvhbj0k0qgbj9gqqfr1976xzvq99-gawk-4.2.1/libexec  /nix/store/f8wbqvhbj0k0qgbj9gqqfr1976xzvq99-gawk-4.2.1/bin
checking for references to /build in /nix/store/f8wbqvhbj0k0qgbj9gqqfr1976xzvq99-gawk-4.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/qm0qqvdd6izs3kw10s19lb5fix12f7qz-gawk-4.2.1-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/qm0qqvdd6izs3kw10s19lb5fix12f7qz-gawk-4.2.1-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/mkaxlj7q20kdnd90fyh69fc9z51isg6n-gawk-4.2.1-man
gzipping man pages under /nix/store/mkaxlj7q20kdnd90fyh69fc9z51isg6n-gawk-4.2.1-man/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/mkaxlj7q20kdnd90fyh69fc9z51isg6n-gawk-4.2.1-man...
/nix/store/f8wbqvhbj0k0qgbj9gqqfr1976xzvq99-gawk-4.2.1
```
