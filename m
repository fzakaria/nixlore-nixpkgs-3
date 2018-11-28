From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Remove static libs using host platform extension
Date: Wed, 28 Nov 2018 10:13:08 +0000
Message-ID: <51155.c442393102@nixpkgs.nixlore.dev>
In-Reply-To: <51155@nixpkgs.nixlore.dev>
References: <51155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51155#issuecomment-442393102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51155&attempt_id=3fad0377-d4c4-4604-b73b-65fd81c2ef1e)

Attempted: postgresql

Partial log (click to expand)
```
checking for references to /build/ in /nix/store/67rbmg39m5xpwqg38mvm59fff4nxhf64-postgresql-9.6.11-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/2rvjbm5rwrykhczypwq8gizq1dvhl6ra-postgresql-9.6.11-doc
strip is /nix/store/6yjvaipy9zffribmc4l13c7i8k19ama5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2rvjbm5rwrykhczypwq8gizq1dvhl6ra-postgresql-9.6.11-doc
checking for references to /build/ in /nix/store/2rvjbm5rwrykhczypwq8gizq1dvhl6ra-postgresql-9.6.11-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/cwmwr0mqd76c8rch1b1aqfjnailbcm11-postgresql-9.6.11-man
gzipping man pages under /nix/store/cwmwr0mqd76c8rch1b1aqfjnailbcm11-postgresql-9.6.11-man/share/man/
strip is /nix/store/6yjvaipy9zffribmc4l13c7i8k19ama5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cwmwr0mqd76c8rch1b1aqfjnailbcm11-postgresql-9.6.11-man
checking for references to /build/ in /nix/store/cwmwr0mqd76c8rch1b1aqfjnailbcm11-postgresql-9.6.11-man...
```
