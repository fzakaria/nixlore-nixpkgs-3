From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.2.0 -> 3.2.1
Date: Tue, 23 Oct 2018 16:54:05 +0000
Message-ID: <48898.c432330159@nixpkgs.nixlore.dev>
In-Reply-To: <48898@nixpkgs.nixlore.dev>
References: <48898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48898#issuecomment-432330159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48898&attempt_id=fc178122-83af-46df-8e40-a31022532189)

Attempted: sundials

Partial log (click to expand)
```
-- Installing: /nix/store/al4m80bbzgavdjdd8da7fi3lrnv1vkka-sundials-3.2.1/share/examples/sunlinsol/pcg/serial/test_sunlinsol.c
-- Installing: /nix/store/al4m80bbzgavdjdd8da7fi3lrnv1vkka-sundials-3.2.1/share/examples/sunlinsol/pcg/serial/sundials_linearsolver.c
-- Installing: /nix/store/al4m80bbzgavdjdd8da7fi3lrnv1vkka-sundials-3.2.1/share/examples/sunlinsol/pcg/serial/sundials_nvector.c
-- Installing: /nix/store/al4m80bbzgavdjdd8da7fi3lrnv1vkka-sundials-3.2.1/share/examples/sunlinsol/pcg/serial/CMakeLists.txt
-- Installing: /nix/store/al4m80bbzgavdjdd8da7fi3lrnv1vkka-sundials-3.2.1/share/examples/sunlinsol/pcg/serial/Makefile
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/al4m80bbzgavdjdd8da7fi3lrnv1vkka-sundials-3.2.1/lib
patching script interpreter paths in /nix/store/al4m80bbzgavdjdd8da7fi3lrnv1vkka-sundials-3.2.1
/nix/store/al4m80bbzgavdjdd8da7fi3lrnv1vkka-sundials-3.2.1
```
