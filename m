From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Fri, 03 Aug 2018 20:17:15 +0000
Message-ID: <44083.c410365106@nixpkgs.nixlore.dev>
In-Reply-To: <44083@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#issuecomment-410365106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44083&attempt_id=d5a68f07-426c-4235-acc9-ef301b9231ca)

Attempted: pkgsCross.raspberryPi.postgresql

Partial log (click to expand)
```
gzipping man pages under /nix/store/gngci1dmdgq0snaybd1v347sa2990rf2-readline-6.3p08-armv6l-unknown-linux-gnueabihf-man/share/man/
patching script interpreter paths in /nix/store/gngci1dmdgq0snaybd1v347sa2990rf2-readline-6.3p08-armv6l-unknown-linux-gnueabihf-man
checking for references to /build in /nix/store/gngci1dmdgq0snaybd1v347sa2990rf2-readline-6.3p08-armv6l-unknown-linux-gnueabihf-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/syqi91zzw4q21gyl33pcg6skiigr31hf-readline-6.3p08-armv6l-unknown-linux-gnueabihf-doc
patching script interpreter paths in /nix/store/syqi91zzw4q21gyl33pcg6skiigr31hf-readline-6.3p08-armv6l-unknown-linux-gnueabihf-doc
checking for references to /build in /nix/store/syqi91zzw4q21gyl33pcg6skiigr31hf-readline-6.3p08-armv6l-unknown-linux-gnueabihf-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/bz0q2fd2c68czf2n21lvj6bbxmy866wz-readline-6.3p08-armv6l-unknown-linux-gnueabihf-info
patching script interpreter paths in /nix/store/bz0q2fd2c68czf2n21lvj6bbxmy866wz-readline-6.3p08-armv6l-unknown-linux-gnueabihf-info
checking for references to /build in /nix/store/bz0q2fd2c68czf2n21lvj6bbxmy866wz-readline-6.3p08-armv6l-unknown-linux-gnueabihf-info...
/nix/store/0sx9j5505xdj12bj0mszxml1sfr9z5gk-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf
```
