From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monit: 5.25.1 -> 5.25.2
Date: Wed, 06 Jun 2018 07:01:00 +0000
Message-ID: <41535.c394962170@nixpkgs.nixlore.dev>
In-Reply-To: <41535@nixpkgs.nixlore.dev>
References: <41535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41535#issuecomment-394962170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41535&attempt_id=d7e5dc78-19f4-409d-921a-b33cf36ea28a)

Attempted: monit

Partial log (click to expand)
```
make[1]: Leaving directory '/build/monit-5.25.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mh4qnd2ljfha67cv20lvkiyxr1cj0ar7-monit-5.25.2
shrinking /nix/store/mh4qnd2ljfha67cv20lvkiyxr1cj0ar7-monit-5.25.2/bin/monit
gzipping man pages under /nix/store/mh4qnd2ljfha67cv20lvkiyxr1cj0ar7-monit-5.25.2/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mh4qnd2ljfha67cv20lvkiyxr1cj0ar7-monit-5.25.2/bin
patching script interpreter paths in /nix/store/mh4qnd2ljfha67cv20lvkiyxr1cj0ar7-monit-5.25.2
checking for references to /build in /nix/store/mh4qnd2ljfha67cv20lvkiyxr1cj0ar7-monit-5.25.2...
/nix/store/mh4qnd2ljfha67cv20lvkiyxr1cj0ar7-monit-5.25.2
```
