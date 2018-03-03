From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.re2 build fails
Date: Sat, 03 Mar 2018 03:12:33 +0000
Message-ID: <35701.c370112232@nixpkgs.nixlore.dev>
In-Reply-To: <35701@nixpkgs.nixlore.dev>
References: <35701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35701#issuecomment-370112232
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't confirm that; `nix-build -A ocaml-ng.ocamlPackages_4_06.janeStreet.re2` on ae7efee4fa9b219ed1c7a10a0dd66739798450df seems to fail with different errors (something about ppx_core).
https://gist.github.com/mt-caret/4bb8a17003c03204899ac76505d27b21
