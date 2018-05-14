From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180412 -> 20180512
Date: Mon, 14 May 2018 12:43:30 +0000
Message-ID: <40496.c388803231@nixpkgs.nixlore.dev>
In-Reply-To: <40496@nixpkgs.nixlore.dev>
References: <40496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40496#issuecomment-388803231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40496&attempt_id=7fa50929-9632-4e2b-ae42-f5ddb5ef0e31)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q76w8g1sirajmls88yxxq1a3g2xnwfj2-chirp-daily-20180512
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q76w8g1sirajmls88yxxq1a3g2xnwfj2-chirp-daily-20180512/bin
patching script interpreter paths in /nix/store/q76w8g1sirajmls88yxxq1a3g2xnwfj2-chirp-daily-20180512
/nix/store/q76w8g1sirajmls88yxxq1a3g2xnwfj2-chirp-daily-20180512/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
/nix/store/q76w8g1sirajmls88yxxq1a3g2xnwfj2-chirp-daily-20180512/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
checking for references to /build in /nix/store/q76w8g1sirajmls88yxxq1a3g2xnwfj2-chirp-daily-20180512...
/nix/store/q76w8g1sirajmls88yxxq1a3g2xnwfj2-chirp-daily-20180512
```
