From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-index: 1.1.6 -> 1.1.7
Date: Tue, 13 Nov 2018 09:29:29 +0000
Message-ID: <50298.c438197095@nixpkgs.nixlore.dev>
In-Reply-To: <50298@nixpkgs.nixlore.dev>
References: <50298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50298#issuecomment-438197095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50298&attempt_id=fd7c2e4c-a6ea-447c-af3e-7d6a99b0394e)

Attempted: ocamlPackages_latest.ocp-index, ocaml-top

Partial log (click to expand)
```
Processing file ocp-index.install as ocp-index.
post-installation fixup
moving /nix/store/wif0239b6sl99cpp8i7h543pdk06z8rr-ocaml4.07.1-ocp-index-1.1.7/man to /nix/store/wif0239b6sl99cpp8i7h543pdk06z8rr-ocaml4.07.1-ocp-index-1.1.7/share/man
moving /nix/store/wif0239b6sl99cpp8i7h543pdk06z8rr-ocaml4.07.1-ocp-index-1.1.7/doc to /nix/store/wif0239b6sl99cpp8i7h543pdk06z8rr-ocaml4.07.1-ocp-index-1.1.7/share/doc
gzipping man pages under /nix/store/wif0239b6sl99cpp8i7h543pdk06z8rr-ocaml4.07.1-ocp-index-1.1.7/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wif0239b6sl99cpp8i7h543pdk06z8rr-ocaml4.07.1-ocp-index-1.1.7/lib  /nix/store/wif0239b6sl99cpp8i7h543pdk06z8rr-ocaml4.07.1-ocp-index-1.1.7/bin
patching script interpreter paths in /nix/store/wif0239b6sl99cpp8i7h543pdk06z8rr-ocaml4.07.1-ocp-index-1.1.7
/nix/store/wif0239b6sl99cpp8i7h543pdk06z8rr-ocaml4.07.1-ocp-index-1.1.7
/nix/store/n80mm85la3db9iqb6s24n2lvz2kkrslv-ocaml4.06.1-ocaml-top-1.1.5
```
