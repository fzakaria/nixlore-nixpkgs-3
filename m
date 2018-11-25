From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opti: init at 1.0.3
Date: Sun, 25 Nov 2018 17:34:54 +0000
Message-ID: <51033.c441457579@nixpkgs.nixlore.dev>
In-Reply-To: <51033@nixpkgs.nixlore.dev>
References: <51033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51033#issuecomment-441457579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51033&attempt_id=edbf5516-5ccc-4f0a-a4d5-72f02899e1f1)

Attempted: ocamlPackages.opti

Partial log (click to expand)
```
   ocamlyacc lib/parser.{ml,mli}
1 rule never reduced
installing
Processing file opti.install as opti.
post-installation fixup
moving /nix/store/ninlqpx2054fqsim84rv2wd4ii1mm9vp-ocaml4.06.1-opti-1.0.3/doc to /nix/store/ninlqpx2054fqsim84rv2wd4ii1mm9vp-ocaml4.06.1-opti-1.0.3/share/doc
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ninlqpx2054fqsim84rv2wd4ii1mm9vp-ocaml4.06.1-opti-1.0.3/lib  /nix/store/ninlqpx2054fqsim84rv2wd4ii1mm9vp-ocaml4.06.1-opti-1.0.3/bin
patching script interpreter paths in /nix/store/ninlqpx2054fqsim84rv2wd4ii1mm9vp-ocaml4.06.1-opti-1.0.3
/nix/store/ninlqpx2054fqsim84rv2wd4ii1mm9vp-ocaml4.06.1-opti-1.0.3
```
