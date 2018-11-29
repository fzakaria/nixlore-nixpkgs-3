From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tychus application
Date: Thu, 29 Nov 2018 21:59:46 +0000
Message-ID: <51047.c443009341@nixpkgs.nixlore.dev>
In-Reply-To: <51047@nixpkgs.nixlore.dev>
References: <51047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51047#issuecomment-443009341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51047&attempt_id=fd6d092f-4c9e-4d4a-aa3b-79725c92ce1c)

Attempted: tychus

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b8p21f0bp7hvrjclp37jkxayyz1zha8y-tychus-0.6.3-bin
shrinking /nix/store/b8p21f0bp7hvrjclp37jkxayyz1zha8y-tychus-0.6.3-bin/bin/tychus
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8p21f0bp7hvrjclp37jkxayyz1zha8y-tychus-0.6.3-bin/bin
patching script interpreter paths in /nix/store/b8p21f0bp7hvrjclp37jkxayyz1zha8y-tychus-0.6.3-bin
checking for references to /build in /nix/store/b8p21f0bp7hvrjclp37jkxayyz1zha8y-tychus-0.6.3-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/b8p21f0bp7hvrjclp37jkxayyz1zha8y-tychus-0.6.3-bin
```
