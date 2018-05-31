From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gapi_ocaml: minor cleaning
Date: Thu, 31 May 2018 19:17:28 +0000
Message-ID: <41197.c393646373@nixpkgs.nixlore.dev>
In-Reply-To: <41197@nixpkgs.nixlore.dev>
References: <41197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41197#issuecomment-393646373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41197&attempt_id=fcdc69ae-9b73-4838-8d97-32dc77b2123c)

Attempted: ocamlPackages.gapi_ocaml, ocamlPackages_4_02.async_ssl

The following builds were skipped because they don't evaluate on x86_64-darwin: google-drive-ocamlfuse

Partial log (click to expand)
```
_build/src/async_ssl.cmxa        => /nix/store/iq0x4s3a87skxv60xqbm40wbqf1cymi9-ocaml-async_ssl-113.33.07/lib/ocaml/4.02.3/site-lib/async_ssl/async_ssl.cmxa
_build/src/async_ssl.cma         => /nix/store/iq0x4s3a87skxv60xqbm40wbqf1cymi9-ocaml-async_ssl-113.33.07/lib/ocaml/4.02.3/site-lib/async_ssl/async_ssl.cma
_build/src/async_ssl.cmi         => /nix/store/iq0x4s3a87skxv60xqbm40wbqf1cymi9-ocaml-async_ssl-113.33.07/lib/ocaml/4.02.3/site-lib/async_ssl/async_ssl.cmi
_build/src/async_ssl.cmt         => /nix/store/iq0x4s3a87skxv60xqbm40wbqf1cymi9-ocaml-async_ssl-113.33.07/lib/ocaml/4.02.3/site-lib/async_ssl/async_ssl.cmt
_build/src/libasync_ssl_stubs.a  => /nix/store/iq0x4s3a87skxv60xqbm40wbqf1cymi9-ocaml-async_ssl-113.33.07/lib/ocaml/4.02.3/site-lib/async_ssl/libasync_ssl_stubs.a
_build/src/dllasync_ssl_stubs.so => /nix/store/iq0x4s3a87skxv60xqbm40wbqf1cymi9-ocaml-async_ssl-113.33.07/lib/ocaml/4.02.3/site-lib//async_ssl/dllasync_ssl_stubs.so
post-installation fixup
patching script interpreter paths in /nix/store/iq0x4s3a87skxv60xqbm40wbqf1cymi9-ocaml-async_ssl-113.33.07
/nix/store/3h14rbh9rj49qwrm5kg111pd3xglkjg3-gapi-ocaml-0.3.6
/nix/store/iq0x4s3a87skxv60xqbm40wbqf1cymi9-ocaml-async_ssl-113.33.07
```
