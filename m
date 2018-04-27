From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: propagate `curl` and `unzip` dependencies
Date: Fri, 27 Apr 2018 18:11:33 +0000
Message-ID: <39619.c385050958@nixpkgs.nixlore.dev>
In-Reply-To: <39619@nixpkgs.nixlore.dev>
References: <39619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39619#issuecomment-385050958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39619&attempt_id=d86ae84d-f389-47ff-b97e-b4e9206c1a81)

Attempted: opam

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zv583567jaa4yvbpgz44chcc0vwyc5bi-opam-1.2.2
shrinking /nix/store/zv583567jaa4yvbpgz44chcc0vwyc5bi-opam-1.2.2/bin/.opam-wrapped
shrinking /nix/store/zv583567jaa4yvbpgz44chcc0vwyc5bi-opam-1.2.2/bin/opam-admin
shrinking /nix/store/zv583567jaa4yvbpgz44chcc0vwyc5bi-opam-1.2.2/bin/opam-installer
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zv583567jaa4yvbpgz44chcc0vwyc5bi-opam-1.2.2/bin
patching script interpreter paths in /nix/store/zv583567jaa4yvbpgz44chcc0vwyc5bi-opam-1.2.2
checking for references to /build in /nix/store/zv583567jaa4yvbpgz44chcc0vwyc5bi-opam-1.2.2...
/nix/store/zv583567jaa4yvbpgz44chcc0vwyc5bi-opam-1.2.2
```
