From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.linenoise: init at 1.1.0
Date: Tue, 05 Jun 2018 18:27:20 +0000
Message-ID: <41489.c394812815@nixpkgs.nixlore.dev>
In-Reply-To: <41489@nixpkgs.nixlore.dev>
References: <41489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41489#issuecomment-394812815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41489&attempt_id=652a777c-7024-4fc9-ae43-a8c2cde0741d)

Attempted: ocamlPackages.linenoise

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/md1ii36vm3bq1aspyhkrdr3b4xkpv7fj-ocaml4.05.0-linenoise-1.1.0/doc to /nix/store/md1ii36vm3bq1aspyhkrdr3b4xkpv7fj-ocaml4.05.0-linenoise-1.1.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/md1ii36vm3bq1aspyhkrdr3b4xkpv7fj-ocaml4.05.0-linenoise-1.1.0
shrinking /nix/store/md1ii36vm3bq1aspyhkrdr3b4xkpv7fj-ocaml4.05.0-linenoise-1.1.0/lib/ocaml/4.05.0/site-lib/stubslibs/dlllinenoise_stubs.so
shrinking /nix/store/md1ii36vm3bq1aspyhkrdr3b4xkpv7fj-ocaml4.05.0-linenoise-1.1.0/lib/ocaml/4.05.0/site-lib/linenoise/linenoise.cmxs
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/md1ii36vm3bq1aspyhkrdr3b4xkpv7fj-ocaml4.05.0-linenoise-1.1.0/lib
patching script interpreter paths in /nix/store/md1ii36vm3bq1aspyhkrdr3b4xkpv7fj-ocaml4.05.0-linenoise-1.1.0
checking for references to /build in /nix/store/md1ii36vm3bq1aspyhkrdr3b4xkpv7fj-ocaml4.05.0-linenoise-1.1.0...
/nix/store/md1ii36vm3bq1aspyhkrdr3b4xkpv7fj-ocaml4.05.0-linenoise-1.1.0
```
