From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 20:46:33 +0000
Message-ID: <39464.c384783630@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#issuecomment-384783630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39464&attempt_id=b37650ab-83db-4e1e-9f2e-f6b6d0b4fb9e)

Attempted: stdenv

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/waw47w7ar0xkj7s7r27frqxk0igb6q56-binutils-2.30/bin
checking for references to /build in /nix/store/waw47w7ar0xkj7s7r27frqxk0igb6q56-binutils-2.30...
shrinking RPATHs of ELF executables and libraries in /nix/store/i312ym69ljwchszigiihprgc3cpn0nh9-binutils-2.30-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/i312ym69ljwchszigiihprgc3cpn0nh9-binutils-2.30-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/xj5gn1ilip82kz9y6iplqp3kn425hhcg-binutils-2.30-man
gzipping man pages under /nix/store/xj5gn1ilip82kz9y6iplqp3kn425hhcg-binutils-2.30-man/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/xj5gn1ilip82kz9y6iplqp3kn425hhcg-binutils-2.30-man...
/nix/store/zpz5va07y02f6wnjls61mqkz4apr4ll8-stdenv-linux
```
