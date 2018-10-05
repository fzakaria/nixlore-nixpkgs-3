From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ezxmlm: init at 1.0.2
Date: Fri, 05 Oct 2018 08:28:21 +0000
Message-ID: <47904.c427286644@nixpkgs.nixlore.dev>
In-Reply-To: <47904@nixpkgs.nixlore.dev>
References: <47904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47904#issuecomment-427286644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47904&attempt_id=a9ed2f04-f8cd-484d-befa-ea572cf6202d)

Attempted: ocamlPackages.ezxmlm

Partial log (click to expand)
```
building
jbuilder build @install --dev
installing
Processing file ezxmlm.install as ezxmlm.
post-installation fixup
moving /nix/store/hlwgwyqq0gr43za96blrll4wiphjwljh-ocaml4.06.1-ezxmlm-1.0.2/doc to /nix/store/hlwgwyqq0gr43za96blrll4wiphjwljh-ocaml4.06.1-ezxmlm-1.0.2/share/doc
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hlwgwyqq0gr43za96blrll4wiphjwljh-ocaml4.06.1-ezxmlm-1.0.2/lib
patching script interpreter paths in /nix/store/hlwgwyqq0gr43za96blrll4wiphjwljh-ocaml4.06.1-ezxmlm-1.0.2
/nix/store/hlwgwyqq0gr43za96blrll4wiphjwljh-ocaml4.06.1-ezxmlm-1.0.2
```
