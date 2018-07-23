From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: 0.0.8 -> 0.0.10
Date: Mon, 23 Jul 2018 21:18:22 +0000
Message-ID: <44023.rc204557035@nixpkgs.nixlore.dev>
In-Reply-To: <44023.patch.62292d3e0d4b@nixpkgs.nixlore.dev>
References: <44023@nixpkgs.nixlore.dev> <44023.patch.62292d3e0d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44023#discussion_r204557035
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
> @@ -52,13 +53,14 @@ in stdenv.mkDerivation {
> [...]
>    '';
>  
>    # Note that we're not installing the typeshed yet.
>    # Improvement for a future version.
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp _build/all/main.native $out/bin/pyre
> +    cp _build/all/main.native $out/bin/pyre.bin

why rename this?
