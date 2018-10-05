From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: include icc profile validation patch
Date: Fri, 05 Oct 2018 21:45:30 +0000
Message-ID: <47937.c427507486@nixpkgs.nixlore.dev>
In-Reply-To: <47937@nixpkgs.nixlore.dev>
References: <47937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47937#issuecomment-427507486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47937&attempt_id=7bbdc8b0-dbea-42b7-aa1a-36278374f976)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sla6f5ighhx09pickcbdvc8w6fvn7rrg-ghostscript-9.24-man
gzipping man pages under /nix/store/sla6f5ighhx09pickcbdvc8w6fvn7rrg-ghostscript-9.24-man/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sla6f5ighhx09pickcbdvc8w6fvn7rrg-ghostscript-9.24-man
checking for references to /build in /nix/store/sla6f5ighhx09pickcbdvc8w6fvn7rrg-ghostscript-9.24-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/7rvdns3cmshqv6qnkf5y3pww8fmjq2mr-ghostscript-9.24-doc
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7rvdns3cmshqv6qnkf5y3pww8fmjq2mr-ghostscript-9.24-doc
checking for references to /build in /nix/store/7rvdns3cmshqv6qnkf5y3pww8fmjq2mr-ghostscript-9.24-doc...
/nix/store/rbz7fcliq4ka63swrc76i5nz4yhxlh29-ghostscript-9.24
```
