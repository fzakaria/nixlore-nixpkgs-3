From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OCaml findlib doesn't install topfind
Date: Fri, 10 Jun 2016 07:35:02 +0000
Message-ID: <16085.c225113375@nixpkgs.nixlore.dev>
In-Reply-To: <16085@nixpkgs.nixlore.dev>
References: <16085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16085#issuecomment-225113375
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant creating a derivation (a "package" in nix terminology) containing a script to launch ocaml with the correct include path. [this](https://gist.github.com/regnat/a15702d80667391f95aaa265ac812466) should do it -- the `makeWrapper` function is described [here](https://nixos.org/wiki/Nix_Runtime_Environment_Wrapper) if you want some more infos about it.
To add it to your packages, you can use http://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides.

Tell me if anything is unclear
