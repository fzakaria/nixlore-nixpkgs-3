From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.3.2 -> 0.4.1
Date: Sat, 28 Jul 2018 16:59:18 +0000
Message-ID: <44084.c408621233@nixpkgs.nixlore.dev>
In-Reply-To: <44084@nixpkgs.nixlore.dev>
References: <44084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44084#issuecomment-408621233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44084&attempt_id=a44c1205-e3d5-41b6-b0f8-75a74898741a)

Attempted: psc-package

Partial log (click to expand)
```
/nix/store/9r2zbi2ld94m9445gfms3489rm1kppg6-psc-package-0.4.1/bin is not in
the system search path.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9r2zbi2ld94m9445gfms3489rm1kppg6-psc-package-0.4.1
shrinking /nix/store/9r2zbi2ld94m9445gfms3489rm1kppg6-psc-package-0.4.1/bin/psc-package
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9r2zbi2ld94m9445gfms3489rm1kppg6-psc-package-0.4.1/bin
patching script interpreter paths in /nix/store/9r2zbi2ld94m9445gfms3489rm1kppg6-psc-package-0.4.1
checking for references to /build in /nix/store/9r2zbi2ld94m9445gfms3489rm1kppg6-psc-package-0.4.1...
/nix/store/9r2zbi2ld94m9445gfms3489rm1kppg6-psc-package-0.4.1
```
