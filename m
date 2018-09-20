From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.elpi: init at 1.0.5
Date: Thu, 20 Sep 2018 06:26:11 +0000
Message-ID: <46934.c423055385@nixpkgs.nixlore.dev>
In-Reply-To: <46934@nixpkgs.nixlore.dev>
References: <46934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46934#issuecomment-423055385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46934&attempt_id=784b778b-1882-4520-b280-7e86b49016e3)

Attempted: ocamlPackages.elpi

Partial log (click to expand)
```
Installed /nix/store/4k34ryfprpicll0lrynfxwjq753jk3y3-ocaml4.06.1-elpi-1.0.5/lib/ocaml/4.06.1/site-lib/elpi/META
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4k34ryfprpicll0lrynfxwjq753jk3y3-ocaml4.06.1-elpi-1.0.5
shrinking /nix/store/4k34ryfprpicll0lrynfxwjq753jk3y3-ocaml4.06.1-elpi-1.0.5/lib/ocaml/4.06.1/site-lib/elpi/elpi
shrinking /nix/store/4k34ryfprpicll0lrynfxwjq753jk3y3-ocaml4.06.1-elpi-1.0.5/bin/elpi
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4k34ryfprpicll0lrynfxwjq753jk3y3-ocaml4.06.1-elpi-1.0.5/lib  /nix/store/4k34ryfprpicll0lrynfxwjq753jk3y3-ocaml4.06.1-elpi-1.0.5/bin
patching script interpreter paths in /nix/store/4k34ryfprpicll0lrynfxwjq753jk3y3-ocaml4.06.1-elpi-1.0.5
checking for references to /build in /nix/store/4k34ryfprpicll0lrynfxwjq753jk3y3-ocaml4.06.1-elpi-1.0.5...
/nix/store/4k34ryfprpicll0lrynfxwjq753jk3y3-ocaml4.06.1-elpi-1.0.5
```
