From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camomile: 0.8.7 -> 1.0.1
Date: Thu, 04 Oct 2018 07:45:13 +0000
Message-ID: <47833.c426918089@nixpkgs.nixlore.dev>
In-Reply-To: <47833@nixpkgs.nixlore.dev>
References: <47833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47833#issuecomment-426918089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47833&attempt_id=9bb61e95-2ab3-489c-90c9-43ee644201dc)

Attempted: ocamlPackages.camomile

Partial log (click to expand)
```
camomilelocaledef Camomile/locales/vi.mar
Warning : normalization option is not supported
installing
Processing file camomile.install as camomile.
post-installation fixup
moving /nix/store/80i9n54vgq7604vqr1lzx947yp0isygk-ocaml4.06.1-camomile-1.0.1/doc to /nix/store/80i9n54vgq7604vqr1lzx947yp0isygk-ocaml4.06.1-camomile-1.0.1/share/doc
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/80i9n54vgq7604vqr1lzx947yp0isygk-ocaml4.06.1-camomile-1.0.1/lib
patching script interpreter paths in /nix/store/80i9n54vgq7604vqr1lzx947yp0isygk-ocaml4.06.1-camomile-1.0.1
/nix/store/80i9n54vgq7604vqr1lzx947yp0isygk-ocaml4.06.1-camomile-1.0.1
```
