From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzma: 5.2.3 -> 5.2.4
Date: Mon, 30 Apr 2018 15:39:09 +0000
Message-ID: <39718.c385437574@nixpkgs.nixlore.dev>
In-Reply-To: <39718@nixpkgs.nixlore.dev>
References: <39718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39718#issuecomment-385437574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39718&attempt_id=ecfa3d50-c7b4-4107-aa83-d2cc223f27db)

Attempted: lzma

Partial log (click to expand)
```
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/m376d7gxabfkbzdyjva69vnh19b3qiiw-xz-5.2.4/lib
checking for references to /build in /nix/store/m376d7gxabfkbzdyjva69vnh19b3qiiw-xz-5.2.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/q65p1rlqfisbkw9ywrrcwn2cv1aq1baa-xz-5.2.4-man
gzipping man pages under /nix/store/q65p1rlqfisbkw9ywrrcwn2cv1aq1baa-xz-5.2.4-man/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/q65p1rlqfisbkw9ywrrcwn2cv1aq1baa-xz-5.2.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/aisaqg50ngcs78y9j8k6nfr9di8xx65m-xz-5.2.4-doc
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/aisaqg50ngcs78y9j8k6nfr9di8xx65m-xz-5.2.4-doc...
```
