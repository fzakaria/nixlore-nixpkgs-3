From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gapi_ocaml: minor cleaning
Date: Thu, 31 May 2018 19:12:09 +0000
Message-ID: <41197.c393644966@nixpkgs.nixlore.dev>
In-Reply-To: <41197@nixpkgs.nixlore.dev>
References: <41197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41197#issuecomment-393644966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41197&attempt_id=1f49d2d3-7031-4b24-a9eb-84ef0cf9045a)

Attempted: ocamlPackages.gapi_ocaml, ocamlPackages_4_02.async_ssl, google-drive-ocamlfuse

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xam9wdxk9x3nbvzlzzj0gc0jbna86f54-ocaml-async_ssl-113.33.07
shrinking /nix/store/xam9wdxk9x3nbvzlzzj0gc0jbna86f54-ocaml-async_ssl-113.33.07/lib/ocaml/4.02.3/site-lib/async_ssl/async_ssl_bindings.cmxs
shrinking /nix/store/xam9wdxk9x3nbvzlzzj0gc0jbna86f54-ocaml-async_ssl-113.33.07/lib/ocaml/4.02.3/site-lib/async_ssl/async_ssl.cmxs
shrinking /nix/store/xam9wdxk9x3nbvzlzzj0gc0jbna86f54-ocaml-async_ssl-113.33.07/lib/ocaml/4.02.3/site-lib/async_ssl/dllasync_ssl_stubs.so
patching script interpreter paths in /nix/store/xam9wdxk9x3nbvzlzzj0gc0jbna86f54-ocaml-async_ssl-113.33.07
checking for references to /build in /nix/store/xam9wdxk9x3nbvzlzzj0gc0jbna86f54-ocaml-async_ssl-113.33.07...
/nix/store/w5ra5hcmxm6bzkyrqaj464sl7h49n2bj-gapi-ocaml-0.3.6
/nix/store/xam9wdxk9x3nbvzlzzj0gc0jbna86f54-ocaml-async_ssl-113.33.07
/nix/store/hshb1cj2wi1k0n6bwa6qa2m59fhaq46g-google-drive-ocamlfuse-0.6.25
```
