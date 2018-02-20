From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Tue, 20 Feb 2018 12:33:04 +0000
Message-ID: <35142.c366963466@nixpkgs.nixlore.dev>
In-Reply-To: <35142@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#issuecomment-366963466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35142&attempt_id=0e460b4b-1648-4be0-82ee-18255b849bd4)

Partial log (click to expand)
```
/nix/store/9wx7k5s365ja4w6z1j17y0p45zqd2239-rpm-4.14.0/lib/rpm/rpmdb_loadcvt: interpreter directive changed from "/bin/bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/9wx7k5s365ja4w6z1j17y0p45zqd2239-rpm-4.14.0/lib/rpm/script.req: interpreter directive changed from "/bin/sh" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/sh"
/nix/store/9wx7k5s365ja4w6z1j17y0p45zqd2239-rpm-4.14.0/lib/rpm/tgpg: interpreter directive changed from "/bin/sh" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/sh"
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q4bxa7wfaf45vcpbf2x0zab7ya8dw9nr-rpm-4.14.0-dev/lib
patching script interpreter paths in /nix/store/q4bxa7wfaf45vcpbf2x0zab7ya8dw9nr-rpm-4.14.0-dev
gzipping man pages under /nix/store/9jafiyszhjjagg7lx0j199qgg9xa353w-rpm-4.14.0-man/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9jafiyszhjjagg7lx0j199qgg9xa353w-rpm-4.14.0-man
/nix/store/9wx7k5s365ja4w6z1j17y0p45zqd2239-rpm-4.14.0
```
