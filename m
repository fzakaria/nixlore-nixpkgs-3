From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opendune: init at 0.9
Date: Tue, 05 Jun 2018 16:09:39 +0000
Message-ID: <41415.c394768286@nixpkgs.nixlore.dev>
In-Reply-To: <41415@nixpkgs.nixlore.dev>
References: <41415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41415#issuecomment-394768286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41415&attempt_id=0c59cc98-b376-44c8-a094-aa590e7b1006)

Attempted: opendune

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/objs/release'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sv37lj29ha7bkcq12gypyvasvpb1nswj-opendune-0.9
shrinking /nix/store/sv37lj29ha7bkcq12gypyvasvpb1nswj-opendune-0.9/bin/opendune
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sv37lj29ha7bkcq12gypyvasvpb1nswj-opendune-0.9/bin
patching script interpreter paths in /nix/store/sv37lj29ha7bkcq12gypyvasvpb1nswj-opendune-0.9
checking for references to /build in /nix/store/sv37lj29ha7bkcq12gypyvasvpb1nswj-opendune-0.9...
/nix/store/sv37lj29ha7bkcq12gypyvasvpb1nswj-opendune-0.9
```
