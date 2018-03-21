From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_tools_versioned: 5.0.1 -> 5.1
Date: Wed, 21 Mar 2018 05:13:16 +0000
Message-ID: <37531.c374835693@nixpkgs.nixlore.dev>
In-Reply-To: <37531@nixpkgs.nixlore.dev>
References: <37531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37531#issuecomment-374835693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37531&attempt_id=c5e32ccc-ee2c-4245-994b-331903cd7416)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4/bin/reactjs_jsx_ppx_v3
shrinking /nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4/bin/testOprint
shrinking /nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4/lib/ocaml/4.05.0/site-lib/reason/reason.cmxs
shrinking /nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4/lib/ocaml/4.05.0/site-lib/reason/rtop/reason.rtop.cmxs
shrinking /nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4/lib/ocaml/4.05.0/site-lib/reason/easy_format/reason.easy_format.cmxs
patching script interpreter paths in /nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4
/nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4/bin/.rtop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/s7gp645dbklyzr65y9w66s8ffbav0mwz-ocaml-4.05.0/bin/ocaml"
checking for references to /tmp/nix-build-ocaml-reason-3.0.4.drv-0 in /nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4...
/nix/store/gn22m0gzq0saav259jqdvz7bjbsvdsh8-ocaml-reason-3.0.4
```
