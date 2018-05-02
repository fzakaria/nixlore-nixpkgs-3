From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzma: 5.2.3 -> 5.2.4
Date: Wed, 02 May 2018 16:10:42 +0000
Message-ID: <39859.c386032845@nixpkgs.nixlore.dev>
In-Reply-To: <39859@nixpkgs.nixlore.dev>
References: <39859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39859#issuecomment-386032845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39859&attempt_id=2c58d309-29eb-4511-a0f5-13839f489d9a)

Attempted: lzma

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gnugrep-3.1.drv-0/grep-3.1'
make[1]: Leaving directory '/private/tmp/nix-build-gnugrep-3.1.drv-0/grep-3.1'
post-installation fixup
gzipping man pages under /nix/store/pnr4ssw3iydbj2m4i56cbr9j124y3g0d-gnugrep-3.1/share/man/
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/pnr4ssw3iydbj2m4i56cbr9j124y3g0d-gnugrep-3.1/bin
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
/nix/store/fhfv730zsz9z139bdip76yb86jy5vrl7-xz-5.2.4-bin
```
