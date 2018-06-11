From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwipe: init at 0.24
Date: Mon, 11 Jun 2018 06:51:04 +0000
Message-ID: <41664.c396139776@nixpkgs.nixlore.dev>
In-Reply-To: <41664@nixpkgs.nixlore.dev>
References: <41664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41664#issuecomment-396139776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41664&attempt_id=3fdba757-bd81-4fe1-be91-1a591426faef)

Attempted: nwipe

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c20yyqc4jhngcjza2262gy1fpsng19f3-nwipe-0.24
shrinking /nix/store/c20yyqc4jhngcjza2262gy1fpsng19f3-nwipe-0.24/bin/nwipe
gzipping man pages under /nix/store/c20yyqc4jhngcjza2262gy1fpsng19f3-nwipe-0.24/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c20yyqc4jhngcjza2262gy1fpsng19f3-nwipe-0.24/bin
patching script interpreter paths in /nix/store/c20yyqc4jhngcjza2262gy1fpsng19f3-nwipe-0.24
checking for references to /build in /nix/store/c20yyqc4jhngcjza2262gy1fpsng19f3-nwipe-0.24...
/nix/store/c20yyqc4jhngcjza2262gy1fpsng19f3-nwipe-0.24
```
