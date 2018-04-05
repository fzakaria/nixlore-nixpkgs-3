From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.3.2-pre -> 0.3.2
Date: Thu, 05 Apr 2018 20:20:24 +0000
Message-ID: <38484.c379063963@nixpkgs.nixlore.dev>
In-Reply-To: <38484@nixpkgs.nixlore.dev>
References: <38484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38484#issuecomment-379063963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38484&attempt_id=aeb9c287-f40c-4904-b66d-8af11ccc9ad6)

Attempted: psc-package

Partial log (click to expand)
```
/nix/store/cnk48kfxkm8grf3v5xsk9gqjnnl7d0m9-psc-package-0.3.2/bin is not in
the system search path.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cnk48kfxkm8grf3v5xsk9gqjnnl7d0m9-psc-package-0.3.2
shrinking /nix/store/cnk48kfxkm8grf3v5xsk9gqjnnl7d0m9-psc-package-0.3.2/bin/psc-package
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cnk48kfxkm8grf3v5xsk9gqjnnl7d0m9-psc-package-0.3.2/bin
patching script interpreter paths in /nix/store/cnk48kfxkm8grf3v5xsk9gqjnnl7d0m9-psc-package-0.3.2
checking for references to /tmp/nix-build-psc-package-0.3.2.drv-0 in /nix/store/cnk48kfxkm8grf3v5xsk9gqjnnl7d0m9-psc-package-0.3.2...
/nix/store/cnk48kfxkm8grf3v5xsk9gqjnnl7d0m9-psc-package-0.3.2
```
