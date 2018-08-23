From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.piqi{,-ocaml}: fix build with OCaml 4.06
Date: Thu, 23 Aug 2018 20:49:38 +0000
Message-ID: <45481.c415566410@nixpkgs.nixlore.dev>
In-Reply-To: <45481@nixpkgs.nixlore.dev>
References: <45481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45481#issuecomment-415566410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45481&attempt_id=3d6461bc-0e6d-4096-b794-64ae92649ec3)

Attempted: ocamlPackages.piqi, ocamlPackages.piqi-ocaml

Partial log (click to expand)
```
wrong ELF type
shrinking /nix/store/m52d5zmfl3g73yb4lg9wbw5yprrvhg0b-piqi-ocaml-0.7.5/bin/piqic-ocaml
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/m52d5zmfl3g73yb4lg9wbw5yprrvhg0b-piqi-ocaml-0.7.5/lib  /nix/store/m52d5zmfl3g73yb4lg9wbw5yprrvhg0b-piqi-ocaml-0.7.5/bin
patching script interpreter paths in /nix/store/m52d5zmfl3g73yb4lg9wbw5yprrvhg0b-piqi-ocaml-0.7.5
checking for references to /build in /nix/store/m52d5zmfl3g73yb4lg9wbw5yprrvhg0b-piqi-ocaml-0.7.5...
wrong ELF type
wrong ELF type
/nix/store/qxirs94xmghcfsspqg0kai3pirndw70c-piqi-0.6.13
/nix/store/m52d5zmfl3g73yb4lg9wbw5yprrvhg0b-piqi-ocaml-0.7.5
```
