From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servant-sphinx-documentation: fix sha256sum
Date: Mon, 13 Aug 2018 10:37:34 +0000
Message-ID: <44948.c412477053@nixpkgs.nixlore.dev>
In-Reply-To: <44948@nixpkgs.nixlore.dev>
References: <44948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44948#issuecomment-412477053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44948&attempt_id=b47d17bc-c743-4cc2-810b-2182e2061d33)

Attempted: haskellPackages.servant

Partial log (click to expand)
```
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pd2wz40xb6a9ny5naqxi8h2isknlri7f-servant-0.14.1/lib
patching script interpreter paths in /nix/store/pd2wz40xb6a9ny5naqxi8h2isknlri7f-servant-0.14.1
checking for references to /build in /nix/store/pd2wz40xb6a9ny5naqxi8h2isknlri7f-servant-0.14.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/fr46hv8nis2fjp7b4506k7jjbgnfxrx1-servant-0.14.1-doc
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fr46hv8nis2fjp7b4506k7jjbgnfxrx1-servant-0.14.1-doc
checking for references to /build in /nix/store/fr46hv8nis2fjp7b4506k7jjbgnfxrx1-servant-0.14.1-doc...
/nix/store/pd2wz40xb6a9ny5naqxi8h2isknlri7f-servant-0.14.1
```
