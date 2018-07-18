From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcm: 1.3.1 -> 1.3.3
Date: Wed, 18 Jul 2018 13:17:24 +0000
Message-ID: <43734.c405926700@nixpkgs.nixlore.dev>
In-Reply-To: <43734@nixpkgs.nixlore.dev>
References: <43734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43734#issuecomment-405926700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43734&attempt_id=300bec60-5735-44ec-9c6e-4713a5077d01)

Attempted: rcm

Partial log (click to expand)
```
 /nix/store/lqnf05qdjshwijs9dr3klzk31y4qkj2g-coreutils-8.29/bin/install -c -m 644 man/rcm.7 '/nix/store/cnvlpqr5v1s9m1z675rh7m6ya81zya9l-rcm-1.3.3/share/man/man7'
make[1]: Leaving directory '/build/rcm-1.3.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cnvlpqr5v1s9m1z675rh7m6ya81zya9l-rcm-1.3.3
gzipping man pages under /nix/store/cnvlpqr5v1s9m1z675rh7m6ya81zya9l-rcm-1.3.3/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cnvlpqr5v1s9m1z675rh7m6ya81zya9l-rcm-1.3.3/bin
patching script interpreter paths in /nix/store/cnvlpqr5v1s9m1z675rh7m6ya81zya9l-rcm-1.3.3
checking for references to /build in /nix/store/cnvlpqr5v1s9m1z675rh7m6ya81zya9l-rcm-1.3.3...
/nix/store/cnvlpqr5v1s9m1z675rh7m6ya81zya9l-rcm-1.3.3
```
