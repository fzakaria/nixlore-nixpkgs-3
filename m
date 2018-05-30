From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Wed, 30 May 2018 23:15:17 +0000
Message-ID: <41068.c393349371@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-393349371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=8b4d60b1-8567-4821-bfbd-0b3d022c7071)

Attempted: boogie, souper, isabelle, haskellPackages.z3

Partial log (click to expand)
```
checking for references to /build in /nix/store/k3gwky9zayj2y3wvkq1q5lki8r35a3dr-z3-4.3.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/y8c849c7qm4lvk0a2g4csxpybfk92yqb-z3-4.3.1-doc
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y8c849c7qm4lvk0a2g4csxpybfk92yqb-z3-4.3.1-doc
checking for references to /build in /nix/store/y8c849c7qm4lvk0a2g4csxpybfk92yqb-z3-4.3.1-doc...
/nix/store/xdl0gcqk2w6hw0a027yvkkaiwyi3pnp4-Boogie-unstable-2018-05-28
/nix/store/0xbavan0b901wf6b3yrszi8038frckjf-souper-unstable-2017-03-23
/nix/store/k8z6p2ppmbhzcizdzlv2j98qw0wr3kvm-isabelle-2017
/nix/store/k3gwky9zayj2y3wvkq1q5lki8r35a3dr-z3-4.3.1
```
