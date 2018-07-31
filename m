From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlp4: init at 4.07+1
Date: Tue, 31 Jul 2018 20:20:38 +0000
Message-ID: <44272.c409354609@nixpkgs.nixlore.dev>
In-Reply-To: <44272@nixpkgs.nixlore.dev>
References: <44272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44272#issuecomment-409354609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44272&attempt_id=09fc43f8-89bb-4d57-b0fc-63212f4eec47)

Attempted: ocaml-ng.ocamlPackages_latest.camlp4

Partial log (click to expand)
```
  install /nix/store/xh146ws016qy73rpf41bapykvm5ipdz2-camlp4-4.07+1/lib/ocaml/4.07.0/site-lib/camlp4/camlp4prof.cmx
  install /nix/store/xh146ws016qy73rpf41bapykvm5ipdz2-camlp4-4.07+1/lib/ocaml/4.07.0/site-lib/camlp4/camlp4prof.o
  install library /nix/store/xh146ws016qy73rpf41bapykvm5ipdz2-camlp4-4.07+1/lib/ocaml/4.07.0/site-lib/camlp4/camlp4lib.a
  install library /nix/store/xh146ws016qy73rpf41bapykvm5ipdz2-camlp4-4.07+1/lib/ocaml/4.07.0/site-lib/camlp4/camlp4fulllib.a
sed -e s/@@VERSION@@/"4.07.0"/g camlp4/META.in > camlp4/META
mkdir -p "/nix/store/xh146ws016qy73rpf41bapykvm5ipdz2-camlp4-4.07+1/lib/ocaml/4.07.0/site-lib"/camlp4/
cp -f camlp4/META "/nix/store/xh146ws016qy73rpf41bapykvm5ipdz2-camlp4-4.07+1/lib/ocaml/4.07.0/site-lib"/camlp4/
post-installation fixup
patching script interpreter paths in /nix/store/xh146ws016qy73rpf41bapykvm5ipdz2-camlp4-4.07+1
/nix/store/xh146ws016qy73rpf41bapykvm5ipdz2-camlp4-4.07+1
```
