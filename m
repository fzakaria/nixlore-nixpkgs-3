From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_u2f: 1.0.4 -> 1.0.5
Date: Fri, 20 Apr 2018 09:01:55 +0000
Message-ID: <39209.c383033698@nixpkgs.nixlore.dev>
In-Reply-To: <39209@nixpkgs.nixlore.dev>
References: <39209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39209#issuecomment-383033698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39209&attempt_id=103a9b66-c1a6-4e76-af08-9f01fe2069c6)

Attempted: pam_u2f

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zhzas3qhahr1cwqp98ddkbb3lp3d055h-pam_u2f-1.0.5
shrinking /nix/store/zhzas3qhahr1cwqp98ddkbb3lp3d055h-pam_u2f-1.0.5/bin/pamu2fcfg
shrinking /nix/store/zhzas3qhahr1cwqp98ddkbb3lp3d055h-pam_u2f-1.0.5/lib/security/pam_u2f.so
gzipping man pages under /nix/store/zhzas3qhahr1cwqp98ddkbb3lp3d055h-pam_u2f-1.0.5/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zhzas3qhahr1cwqp98ddkbb3lp3d055h-pam_u2f-1.0.5/lib  /nix/store/zhzas3qhahr1cwqp98ddkbb3lp3d055h-pam_u2f-1.0.5/bin
patching script interpreter paths in /nix/store/zhzas3qhahr1cwqp98ddkbb3lp3d055h-pam_u2f-1.0.5
checking for references to /build in /nix/store/zhzas3qhahr1cwqp98ddkbb3lp3d055h-pam_u2f-1.0.5...
/nix/store/zhzas3qhahr1cwqp98ddkbb3lp3d055h-pam_u2f-1.0.5
```
