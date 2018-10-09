From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickserve: init at 2018
Date: Tue, 09 Oct 2018 23:40:06 +0000
Message-ID: <48083.c428389460@nixpkgs.nixlore.dev>
In-Reply-To: <48083@nixpkgs.nixlore.dev>
References: <48083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48083#issuecomment-428389460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48083&attempt_id=e7a24138-e951-4e2e-b045-c17f4719ccbf)

Attempted: quickserve

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nnwpzd5k6ybwa8f3ahlrzb6rmpgl4h8g-quickserve
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nnwpzd5k6ybwa8f3ahlrzb6rmpgl4h8g-quickserve/bin
patching script interpreter paths in /nix/store/nnwpzd5k6ybwa8f3ahlrzb6rmpgl4h8g-quickserve
checking for references to /build in /nix/store/nnwpzd5k6ybwa8f3ahlrzb6rmpgl4h8g-quickserve...
/nix/store/nnwpzd5k6ybwa8f3ahlrzb6rmpgl4h8g-quickserve
```
