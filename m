From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlbuild: 0.12.0 -> 0.13.1
Date: Fri, 09 Nov 2018 15:41:05 +0000
Message-ID: <50025.c437398322@nixpkgs.nixlore.dev>
In-Reply-To: <50025@nixpkgs.nixlore.dev>
References: <50025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50025#issuecomment-437398322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50025&attempt_id=21ed2717-1944-451c-8245-7365ae17e3fe)

Attempted: abella, acgtk, beluga

The following builds were skipped because they don't evaluate on aarch64-linux: alt-ergo, coccinelle

Partial log (click to expand)
```
shrinking /nix/store/h4vba29k2mv6flin69xyw9q98bgnymli-beluga-20180403/bin/lex_dump
shrinking /nix/store/h4vba29k2mv6flin69xyw9q98bgnymli-beluga-20180403/bin/beluga
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h4vba29k2mv6flin69xyw9q98bgnymli-beluga-20180403/bin
patching script interpreter paths in /nix/store/h4vba29k2mv6flin69xyw9q98bgnymli-beluga-20180403
/nix/store/h4vba29k2mv6flin69xyw9q98bgnymli-beluga-20180403/share/beluga/tools/synconv: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/h4vba29k2mv6flin69xyw9q98bgnymli-beluga-20180403...
/nix/store/svk6k12ic23hn4212cwh7caddqrn7i9y-abella-2.0.5
/nix/store/gl6mlxbfszfrwxvav8xxczfg3vxm7wjw-acgtk-1.5.0
/nix/store/h4vba29k2mv6flin69xyw9q98bgnymli-beluga-20180403
```
