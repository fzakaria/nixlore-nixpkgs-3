From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 05:15:09 +0000
Message-ID: <39464.c384163048@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#issuecomment-384163048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39464&attempt_id=befd3a82-7051-49e1-86f5-a548946d8ea5)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/6xnnwblimc9pdwllz119k54npqgl8hv5-findutils-4.6.0/libexec/code
shrinking /nix/store/6xnnwblimc9pdwllz119k54npqgl8hv5-findutils-4.6.0/libexec/bigram
gzipping man pages under /nix/store/6xnnwblimc9pdwllz119k54npqgl8hv5-findutils-4.6.0/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/6xnnwblimc9pdwllz119k54npqgl8hv5-findutils-4.6.0/libexec  /nix/store/6xnnwblimc9pdwllz119k54npqgl8hv5-findutils-4.6.0/bin
checking for references to /build in /nix/store/6xnnwblimc9pdwllz119k54npqgl8hv5-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/slrm1xv0sb8wyqr60rnxwy8mar0w2fmb-findutils-4.6.0-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/slrm1xv0sb8wyqr60rnxwy8mar0w2fmb-findutils-4.6.0-info...
building '/nix/store/2kn3am97iq2r4jhmxwasgz14sdhv3vh4-stdenv-linux.drv'...
```
