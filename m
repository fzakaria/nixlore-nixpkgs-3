From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.linenoise: init at 1.1.0
Date: Tue, 05 Jun 2018 22:24:03 +0000
Message-ID: <41489.c394879783@nixpkgs.nixlore.dev>
In-Reply-To: <41489@nixpkgs.nixlore.dev>
References: <41489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41489#issuecomment-394879783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41489&attempt_id=09c7389a-e490-4bd4-af4a-f2bfeccf742e)

Attempted: ocamlPackages.linenoise

Partial log (click to expand)
```
Creating directory /nix/store/bj6i1spgxh77rlpnprba7lz25frl8348-ocaml4.05.0-linenoise-1.1.0/lib/ocaml/4.05.0/site-lib/stubslibs
_build/install/default/lib/stublibs/dlllinenoise_stubs.so => /nix/store/bj6i1spgxh77rlpnprba7lz25frl8348-ocaml4.05.0-linenoise-1.1.0/lib/ocaml/4.05.0/site-lib/stubslibs/dlllinenoise_stubs.so
Creating directory /nix/store/bj6i1spgxh77rlpnprba7lz25frl8348-ocaml4.05.0-linenoise-1.1.0/doc/linenoise
_build/install/default/doc/linenoise/README.md => /nix/store/bj6i1spgxh77rlpnprba7lz25frl8348-ocaml4.05.0-linenoise-1.1.0/doc/linenoise/README.md
post-installation fixup
moving /nix/store/bj6i1spgxh77rlpnprba7lz25frl8348-ocaml4.05.0-linenoise-1.1.0/doc to /nix/store/bj6i1spgxh77rlpnprba7lz25frl8348-ocaml4.05.0-linenoise-1.1.0/share/doc
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bj6i1spgxh77rlpnprba7lz25frl8348-ocaml4.05.0-linenoise-1.1.0/lib
patching script interpreter paths in /nix/store/bj6i1spgxh77rlpnprba7lz25frl8348-ocaml4.05.0-linenoise-1.1.0
/nix/store/bj6i1spgxh77rlpnprba7lz25frl8348-ocaml4.05.0-linenoise-1.1.0
```
