From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.8 -> 0.18.9
Date: Thu, 26 Apr 2018 10:45:52 +0000
Message-ID: <39537.c384595557@nixpkgs.nixlore.dev>
In-Reply-To: <39537@nixpkgs.nixlore.dev>
References: <39537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39537#issuecomment-384595557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39537&attempt_id=9481c823-0860-483a-aaab-19bc25a04550)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dcjs503cl1hiq4i0p1f71bh7f52wp48h-libraw-0.18.9-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dcjs503cl1hiq4i0p1f71bh7f52wp48h-libraw-0.18.9-dev/lib
patching script interpreter paths in /nix/store/dcjs503cl1hiq4i0p1f71bh7f52wp48h-libraw-0.18.9-dev
checking for references to /build in /nix/store/dcjs503cl1hiq4i0p1f71bh7f52wp48h-libraw-0.18.9-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c2n80xzpkkkbglxi8w3grz8vzg5fp7vq-libraw-0.18.9-doc
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c2n80xzpkkkbglxi8w3grz8vzg5fp7vq-libraw-0.18.9-doc
checking for references to /build in /nix/store/c2n80xzpkkkbglxi8w3grz8vzg5fp7vq-libraw-0.18.9-doc...
/nix/store/hv8m9giqq0a7s33aalqib5acx2vl1ls7-libraw-0.18.9
```
