From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-2.*: Clean up `libtool` propagation fixes
Date: Thu, 22 Mar 2018 21:04:29 +0000
Message-ID: <37651.c375457052@nixpkgs.nixlore.dev>
In-Reply-To: <37651@nixpkgs.nixlore.dev>
References: <37651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37651#issuecomment-375457052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37651&attempt_id=f48b8ee8-2c7f-4909-a293-1241e313ef29)

Attempted: guile_2_2, guile_2_0

Partial log (click to expand)
```
cannot find section .dynstr
shrinking RPATHs of ELF executables and libraries in /nix/store/9x62q5cc3z6akvwv33iw8ld8q9p6z2f5-guile-2.2.3-dev
strip is /nix/store/v4mdyzyvl3adg3wsr7v0z5l3sp192kin-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9x62q5cc3z6akvwv33iw8ld8q9p6z2f5-guile-2.2.3-dev/lib
patching script interpreter paths in /nix/store/9x62q5cc3z6akvwv33iw8ld8q9p6z2f5-guile-2.2.3-dev
checking for references to /tmp/nix-build-guile-2.2.3.drv-0 in /nix/store/9x62q5cc3z6akvwv33iw8ld8q9p6z2f5-guile-2.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/7hyf6kd6gp1zzap1jq68qbapacsvq9q6-guile-2.2.3-info
strip is /nix/store/v4mdyzyvl3adg3wsr7v0z5l3sp192kin-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7hyf6kd6gp1zzap1jq68qbapacsvq9q6-guile-2.2.3-info
checking for references to /tmp/nix-build-guile-2.2.3.drv-0 in /nix/store/7hyf6kd6gp1zzap1jq68qbapacsvq9q6-guile-2.2.3-info...
```
