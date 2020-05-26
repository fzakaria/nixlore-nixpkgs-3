From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Declare several versions of OCamlformat
Date: Tue, 26 May 2020 07:30:31 +0000
Message-ID: <88799.rc430209751@nixpkgs.nixlore.dev>
In-Reply-To: <88799.patch.bd1212313a2f@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev> <88799.patch.bd1212313a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799#discussion_r430209751
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
> @@ -25,11 +56,49 @@ with ocamlPackages; buildDunePackage rec {
>      fix
>      menhir
>    ];
> +in
> +
> +rec {

Can you link your skript here so we can decide in future, which versions of ocamlformat to keep?
