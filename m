From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.4.1 -> 0.4.2
Date: Fri, 09 Nov 2018 08:20:25 +0000
Message-ID: <49997.c437284513@nixpkgs.nixlore.dev>
In-Reply-To: <49997@nixpkgs.nixlore.dev>
References: <49997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49997#issuecomment-437284513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49997&attempt_id=60cf8b51-4e38-439d-8e30-8255c5c30206)

Attempted: psc-package

Partial log (click to expand)
```
/nix/store/6qdnj9zw1hg38zx6bkgmkz8zidf8ym6x-psc-package-0.4.2/bin is not in
the system search path.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6qdnj9zw1hg38zx6bkgmkz8zidf8ym6x-psc-package-0.4.2
shrinking /nix/store/6qdnj9zw1hg38zx6bkgmkz8zidf8ym6x-psc-package-0.4.2/bin/psc-package
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6qdnj9zw1hg38zx6bkgmkz8zidf8ym6x-psc-package-0.4.2/bin
patching script interpreter paths in /nix/store/6qdnj9zw1hg38zx6bkgmkz8zidf8ym6x-psc-package-0.4.2
checking for references to /build in /nix/store/6qdnj9zw1hg38zx6bkgmkz8zidf8ym6x-psc-package-0.4.2...
/nix/store/6qdnj9zw1hg38zx6bkgmkz8zidf8ym6x-psc-package-0.4.2
```
