From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_extlib: 1.7.4 -> 1.7.5
Date: Mon, 13 Aug 2018 22:54:37 +0000
Message-ID: <44736.c412692658@nixpkgs.nixlore.dev>
In-Reply-To: <44736@nixpkgs.nixlore.dev>
References: <44736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44736#issuecomment-412692658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44736&attempt_id=0212dd65-480d-4722-aaa9-3d8962bd6b6c)

Attempted: ocamlPackages.ocaml_extlib, beluga

The following builds were skipped because they don't evaluate on x86_64-darwin: virt-top

Partial log (click to expand)
```
mkdir -p bin
cp _build/src/beluga/main.native bin/beluga
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i02bwlk00ixx239g9h6fkzmdq2cfw3w3-beluga-20180403/bin
patching script interpreter paths in /nix/store/i02bwlk00ixx239g9h6fkzmdq2cfw3w3-beluga-20180403
/nix/store/i02bwlk00ixx239g9h6fkzmdq2cfw3w3-beluga-20180403/share/beluga/tools/synconv: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/0sszkpammmhmiixg8a4gxs8r2sa6bswv-ocaml4.05.0-extlib-1.7.5
/nix/store/i02bwlk00ixx239g9h6fkzmdq2cfw3w3-beluga-20180403
```
