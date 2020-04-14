From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_ocamlPackages.janeStreet:_0.12_=E2=86=92_0.13?=
Date: Tue, 14 Apr 2020 04:30:40 +0000
Message-ID: <85137.rc407860299@nixpkgs.nixlore.dev>
In-Reply-To: <85137.patch.846752496eb8@nixpkgs.nixlore.dev>
References: <85137@nixpkgs.nixlore.dev> <85137.patch.846752496eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85137#discussion_r407860299
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bistro/default.nix b/pkgs/development/ocaml-modules/bistro/default.nix
> @@ -12,6 +12,11 @@ buildDunePackage rec {
>      sha256 = "114gq48cpj2mvycypa9lfyqqb26wa2gkdfwkcqhnx7m6sdwv9a38";
>    };
>  
> +  patches = [(fetchpatch {
> +    url = https://github.com/pveber/bistro/commit/0931db43a146ad7829dff5120161a775f732a878.patch;

Quote `url`?  Also, consider including a comment regarding this patch?
