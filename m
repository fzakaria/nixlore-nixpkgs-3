From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidsoap: 1.1.1 -> 1.3.4
Date: Wed, 10 Oct 2018 20:34:59 +0000
Message-ID: <48038.c428721464@nixpkgs.nixlore.dev>
In-Reply-To: <48038@nixpkgs.nixlore.dev>
References: <48038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48038#issuecomment-428721464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48038&attempt_id=35cc35c1-1606-4b67-9e2b-a1f85d6b4eb6)

Attempted: liquidsoap

Partial log (click to expand)
```
make[1]: Leaving directory '/build/liquidsoap-1.3.4-full/liquidsoap-1.3.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kcvww7cpr7wmhwyhhib38wb81gak4d0p-liquidsoap-full-1.3.4
shrinking /nix/store/kcvww7cpr7wmhwyhhib38wb81gak4d0p-liquidsoap-full-1.3.4/bin/liquidsoap
gzipping man pages under /nix/store/kcvww7cpr7wmhwyhhib38wb81gak4d0p-liquidsoap-full-1.3.4/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kcvww7cpr7wmhwyhhib38wb81gak4d0p-liquidsoap-full-1.3.4/lib  /nix/store/kcvww7cpr7wmhwyhhib38wb81gak4d0p-liquidsoap-full-1.3.4/bin
patching script interpreter paths in /nix/store/kcvww7cpr7wmhwyhhib38wb81gak4d0p-liquidsoap-full-1.3.4
checking for references to /build in /nix/store/kcvww7cpr7wmhwyhhib38wb81gak4d0p-liquidsoap-full-1.3.4...
/nix/store/kcvww7cpr7wmhwyhhib38wb81gak4d0p-liquidsoap-full-1.3.4
```
