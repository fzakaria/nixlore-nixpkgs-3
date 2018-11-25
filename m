From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opti: init at 1.0.3
Date: Sun, 25 Nov 2018 17:34:44 +0000
Message-ID: <51033.c441457569@nixpkgs.nixlore.dev>
In-Reply-To: <51033@nixpkgs.nixlore.dev>
References: <51033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51033#issuecomment-441457569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51033&attempt_id=14653401-6102-4ee3-91a1-2626c4a584c7)

Attempted: ocamlPackages.opti

Partial log (click to expand)
```
Processing file opti.install as opti.
post-installation fixup
moving /nix/store/a9acwf4kvpccpiqn7z6hgpvbv1k8p7bi-ocaml4.06.1-opti-1.0.3/doc to /nix/store/a9acwf4kvpccpiqn7z6hgpvbv1k8p7bi-ocaml4.06.1-opti-1.0.3/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/a9acwf4kvpccpiqn7z6hgpvbv1k8p7bi-ocaml4.06.1-opti-1.0.3
shrinking /nix/store/a9acwf4kvpccpiqn7z6hgpvbv1k8p7bi-ocaml4.06.1-opti-1.0.3/bin/opti
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a9acwf4kvpccpiqn7z6hgpvbv1k8p7bi-ocaml4.06.1-opti-1.0.3/lib  /nix/store/a9acwf4kvpccpiqn7z6hgpvbv1k8p7bi-ocaml4.06.1-opti-1.0.3/bin
patching script interpreter paths in /nix/store/a9acwf4kvpccpiqn7z6hgpvbv1k8p7bi-ocaml4.06.1-opti-1.0.3
checking for references to /build in /nix/store/a9acwf4kvpccpiqn7z6hgpvbv1k8p7bi-ocaml4.06.1-opti-1.0.3...
/nix/store/a9acwf4kvpccpiqn7z6hgpvbv1k8p7bi-ocaml4.06.1-opti-1.0.3
```
