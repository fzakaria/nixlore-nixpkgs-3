From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzma: 5.2.3 -> 5.2.4
Date: Wed, 02 May 2018 16:19:33 +0000
Message-ID: <39859.c386035699@nixpkgs.nixlore.dev>
In-Reply-To: <39859@nixpkgs.nixlore.dev>
References: <39859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39859#issuecomment-386035699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39859&attempt_id=cd4a1233-171b-4bc6-b6bd-4a5321063b84)

Attempted: lzma

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/m74wbk41a6kw6swlc3mzab3mi7ywr4nr-xz-5.2.4/lib
checking for references to /build in /nix/store/m74wbk41a6kw6swlc3mzab3mi7ywr4nr-xz-5.2.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/r8kxwhn4059rwm0dminrbmvy4y9q6n9q-xz-5.2.4-man
gzipping man pages under /nix/store/r8kxwhn4059rwm0dminrbmvy4y9q6n9q-xz-5.2.4-man/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/r8kxwhn4059rwm0dminrbmvy4y9q6n9q-xz-5.2.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/20ybvgkwqqszxmksz5ac19wgygphx2mp-xz-5.2.4-doc
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/20ybvgkwqqszxmksz5ac19wgygphx2mp-xz-5.2.4-doc...
/nix/store/5hic9j92ac3v1m96rnv3kpiswpzxwd5i-xz-5.2.4-bin
```
