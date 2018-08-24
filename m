From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.menhir: 20170712 -> 20180530
Date: Fri, 24 Aug 2018 12:55:02 +0000
Message-ID: <45566.c415750246@nixpkgs.nixlore.dev>
In-Reply-To: <45566@nixpkgs.nixlore.dev>
References: <45566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45566#issuecomment-415750246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45566&attempt_id=4d1d9172-e486-4d95-985e-1496b544d864)

Attempted: reason

The following builds were skipped because they don't evaluate on x86_64-darwin: compcert, verasco

Partial log (click to expand)
```
Warning 58: no cmx file was found in path for module UTop, and its interface was not compiled with -opaque
installing
Processing file reason.install as reason.
Processing file rtop.install as rtop.
post-installation fixup
moving /nix/store/cjdnhyxxinppx86rncklxifa108lll65-ocaml-reason-3.3.3/doc to /nix/store/cjdnhyxxinppx86rncklxifa108lll65-ocaml-reason-3.3.3/share/doc
patching script interpreter paths in /nix/store/cjdnhyxxinppx86rncklxifa108lll65-ocaml-reason-3.3.3
/nix/store/cjdnhyxxinppx86rncklxifa108lll65-ocaml-reason-3.3.3/bin/.rtop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/bash"
/nix/store/cjdnhyxxinppx86rncklxifa108lll65-ocaml-reason-3.3.3/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/8s1c9yndhd58wl8j2z20n0wm2hwvsqfk-ocaml-4.05.0/bin/ocaml"
/nix/store/cjdnhyxxinppx86rncklxifa108lll65-ocaml-reason-3.3.3
```
