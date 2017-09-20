From: "winniequinn" <winniequinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: use aspcud on darwin
Date: Wed, 20 Sep 2017 04:53:00 +0000
Message-ID: <29336.c330744690@nixpkgs.nixlore.dev>
In-Reply-To: <29336@nixpkgs.nixlore.dev>
References: <29336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29336#issuecomment-330744690
X-GitHub-Login: winniequinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still temporarily broken because [the nixpkgs OCaml csv package](https://github.com/NixOS/nixpkgs/blob/574f3c3bfef49c682490e065b8f93e93ed49038b/pkgs/development/ocaml-modules/csv/default.nix) is still using the broken URL. Everything has been [fixed upstream](https://github.com/ocaml/opam-repository/pull/10292), albeit in a way that leaves us a bit stranded in terms of semver constraints (as the next newer version of csv is 2.0).
