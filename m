From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlbuild: 0.12.0 -> 0.13.1
Date: Fri, 09 Nov 2018 15:41:28 +0000
Message-ID: <50025.c437398441@nixpkgs.nixlore.dev>
In-Reply-To: <50025@nixpkgs.nixlore.dev>
References: <50025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50025#issuecomment-437398441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50025&attempt_id=16926e9a-1591-4c16-aebb-651df8891538)

Attempted: abella, acgtk, beluga, coccinelle

The following builds were skipped because they don't evaluate on x86_64-darwin: alt-ergo

Partial log (click to expand)
```
Processing file acgtkLib.install as acgtkLib.
post-installation fixup
moving /nix/store/dqa88yhpr5nx259880lrgdx0bw3wfa92-acgtk-1.5.0/doc to /nix/store/dqa88yhpr5nx259880lrgdx0bw3wfa92-acgtk-1.5.0/share/doc
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dqa88yhpr5nx259880lrgdx0bw3wfa92-acgtk-1.5.0/lib  /nix/store/dqa88yhpr5nx259880lrgdx0bw3wfa92-acgtk-1.5.0/bin
patching script interpreter paths in /nix/store/dqa88yhpr5nx259880lrgdx0bw3wfa92-acgtk-1.5.0
/nix/store/5ra103nw0chrsqrpp72blxvr1d19ka7m-abella-2.0.5
/nix/store/dqa88yhpr5nx259880lrgdx0bw3wfa92-acgtk-1.5.0
/nix/store/9cj6dbxpilk888bfdsfdjcwydvnl1y6w-beluga-20180403
/nix/store/zbrc4z0b420r67yrdlxz6c49y15dvdpk-coccinelle-1.0.6
```
