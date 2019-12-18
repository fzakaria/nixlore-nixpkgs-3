From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dune: init at 2.1.0
Date: Wed, 18 Dec 2019 15:53:45 +0000
Message-ID: <74261.rc359423394@nixpkgs.nixlore.dev>
In-Reply-To: <74261.rc357911152@nixpkgs.nixlore.dev>
References: <74261@nixpkgs.nixlore.dev> <74261.rc357911152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74261#discussion_r359423394
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stdint/default.nix b/pkgs/development/ocaml-modules/stdint/default.nix
> @@ -13,8 +13,20 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ ocaml findlib dune ];
>  
> +  patches = [
> +    # Fetch dune patch @mor1 fork. TODO(marsam): create a PR in upstream

Thanks, fixed
