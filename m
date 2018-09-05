From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Wed, 05 Sep 2018 19:29:50 +0000
Message-ID: <46108.c418853181@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-418853181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46108&attempt_id=11d48493-da75-458f-9269-61248e370857)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/47wvfxxmipwzsjhbr7qp39vjm0wai0q6-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/47wvfxxmipwzsjhbr7qp39vjm0wai0q6-findutils-4.6.0/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/47wvfxxmipwzsjhbr7qp39vjm0wai0q6-findutils-4.6.0/libexec  /nix/store/47wvfxxmipwzsjhbr7qp39vjm0wai0q6-findutils-4.6.0/bin
checking for references to /build in /nix/store/47wvfxxmipwzsjhbr7qp39vjm0wai0q6-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/mfg6a2bmwjyj79w1f3s4813szixi337f-findutils-4.6.0-info
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/mfg6a2bmwjyj79w1f3s4813szixi337f-findutils-4.6.0-info...
building '/nix/store/kwgrkg6z99nq9j2flashhc9jl0gbk207-stdenv-linux.drv'...
/nix/store/syn3p6a0xk1livqsqv41avdddh7660ww-stdenv-linux
```
