From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.utop: 1.19.3 -> 2.1.0
Date: Thu, 28 Jun 2018 20:57:09 +0000
Message-ID: <42734.c401170905@nixpkgs.nixlore.dev>
In-Reply-To: <42734@nixpkgs.nixlore.dev>
References: <42734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42734#issuecomment-401170905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42734&attempt_id=b64ee65c-eb87-4e51-83d1-6ded92587991)

Attempted: ocamlPackages.utop

Partial log (click to expand)
```
installing
Processing file utop.install as utop.
post-installation fixup
moving /nix/store/p7zwdj1n6vmizrhk7vb0alkbj66ljfj4-utop-2.1.0/man to /nix/store/p7zwdj1n6vmizrhk7vb0alkbj66ljfj4-utop-2.1.0/share/man
moving /nix/store/p7zwdj1n6vmizrhk7vb0alkbj66ljfj4-utop-2.1.0/doc to /nix/store/p7zwdj1n6vmizrhk7vb0alkbj66ljfj4-utop-2.1.0/share/doc
gzipping man pages under /nix/store/p7zwdj1n6vmizrhk7vb0alkbj66ljfj4-utop-2.1.0/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7zwdj1n6vmizrhk7vb0alkbj66ljfj4-utop-2.1.0/lib  /nix/store/p7zwdj1n6vmizrhk7vb0alkbj66ljfj4-utop-2.1.0/bin
patching script interpreter paths in /nix/store/p7zwdj1n6vmizrhk7vb0alkbj66ljfj4-utop-2.1.0
/nix/store/p7zwdj1n6vmizrhk7vb0alkbj66ljfj4-utop-2.1.0
```
