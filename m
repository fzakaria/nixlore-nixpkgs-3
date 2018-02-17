From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: refactoring dependency paths
Date: Sat, 17 Feb 2018 13:02:51 +0000
Message-ID: <34867.c366440155@nixpkgs.nixlore.dev>
In-Reply-To: <34867@nixpkgs.nixlore.dev>
References: <34867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34867#issuecomment-366440155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34867&attempt_id=e182662e-06bc-478e-b409-15ee474203b0)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c5b3h5394hw5n8whlr0yqivgzs4fagrx-memo-0.2
gzipping man pages under /nix/store/c5b3h5394hw5n8whlr0yqivgzs4fagrx-memo-0.2/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5b3h5394hw5n8whlr0yqivgzs4fagrx-memo-0.2/bin
patching script interpreter paths in /nix/store/c5b3h5394hw5n8whlr0yqivgzs4fagrx-memo-0.2
/nix/store/c5b3h5394hw5n8whlr0yqivgzs4fagrx-memo-0.2/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/c5b3h5394hw5n8whlr0yqivgzs4fagrx-memo-0.2...
/nix/store/c5b3h5394hw5n8whlr0yqivgzs4fagrx-memo-0.2
```
