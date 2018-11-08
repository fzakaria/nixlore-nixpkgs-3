From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish6: 6.1.0 -> 6.1.1
Date: Thu, 08 Nov 2018 15:33:01 +0000
Message-ID: <49908.c437038039@nixpkgs.nixlore.dev>
In-Reply-To: <49908@nixpkgs.nixlore.dev>
References: <49908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49908#issuecomment-437038039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49908&attempt_id=3eb68d67-059f-4649-9c83-a513a2f97474)

Attempted: varnish6

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jwia46rjnw5ya9z4xnljs1hcckzrlnaf-varnish-6.1.1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwia46rjnw5ya9z4xnljs1hcckzrlnaf-varnish-6.1.1-dev/lib
patching script interpreter paths in /nix/store/jwia46rjnw5ya9z4xnljs1hcckzrlnaf-varnish-6.1.1-dev
checking for references to /build in /nix/store/jwia46rjnw5ya9z4xnljs1hcckzrlnaf-varnish-6.1.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/wqdk57da7vjns6vinjycslyi8816xxys-varnish-6.1.1-man
gzipping man pages under /nix/store/wqdk57da7vjns6vinjycslyi8816xxys-varnish-6.1.1-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wqdk57da7vjns6vinjycslyi8816xxys-varnish-6.1.1-man
checking for references to /build in /nix/store/wqdk57da7vjns6vinjycslyi8816xxys-varnish-6.1.1-man...
```
