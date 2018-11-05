From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Mon, 05 Nov 2018 16:19:23 +0000
Message-ID: <49684.rc230813706@nixpkgs.nixlore.dev>
In-Reply-To: <49684.rc230719481@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.rc230719481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230813706
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -17,6 +17,8 @@ let
>  
>      buildOcaml = callPackage ../build-support/ocaml { };
>  
> +    dunePackage = callPackage ../build-support/ocaml/dune.nix {};

Well, right, although I can't tell if you can go very far using Nix without having read nix pills. Anyways, for the sake of advancing this PR, I will now go ahead and apply the name change you suggested.
