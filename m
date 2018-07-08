From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.equations: enable for Coq 8.8
Date: Sun, 08 Jul 2018 12:04:51 +0000
Message-ID: <43216.c403283020@nixpkgs.nixlore.dev>
In-Reply-To: <43216@nixpkgs.nixlore.dev>
References: <43216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43216#issuecomment-403283020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43216&attempt_id=fed91069-a07c-4c2f-9675-1667704bfd29)

Attempted: coqPackages_8_8.equations

Partial log (click to expand)
```
INSTALL src/simplify.cmx /nix/store/8bnhybmrs0jp483pplv2abdpffw5wdjq-coq8.8-equations-1.0/lib/coq/8.8/user-contrib/Equations/
INSTALL src/extra_tactics.cmx /nix/store/8bnhybmrs0jp483pplv2abdpffw5wdjq-coq8.8-equations-1.0/lib/coq/8.8/user-contrib/Equations/
INSTALL src/equations_plugin_mod.cmx /nix/store/8bnhybmrs0jp483pplv2abdpffw5wdjq-coq8.8-equations-1.0/lib/coq/8.8/user-contrib/Equations/
make[1]: Entering directory '/private/tmp/nix-build-coq8.8-equations-1.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-coq8.8-equations-1.0.drv-0/source'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8bnhybmrs0jp483pplv2abdpffw5wdjq-coq8.8-equations-1.0/lib
patching script interpreter paths in /nix/store/8bnhybmrs0jp483pplv2abdpffw5wdjq-coq8.8-equations-1.0
/nix/store/8bnhybmrs0jp483pplv2abdpffw5wdjq-coq8.8-equations-1.0
```
