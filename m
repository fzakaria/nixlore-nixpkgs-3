From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumatools: init at 1.0.34
Date: Fri, 12 Apr 2019 00:56:45 +0000
Message-ID: <58534.rc274729201@nixpkgs.nixlore.dev>
In-Reply-To: <58534.patch.90b4796c6079@nixpkgs.nixlore.dev>
References: <58534@nixpkgs.nixlore.dev> <58534.patch.90b4796c6079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58534#discussion_r274729201
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sumatools/default.nix b/pkgs/applications/science/biology/sumatools/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv, fetchFromGitLab, gcc, zlib }:
> +
> +let
> +  nativeBuildInputs = [ gcc ];
> +  meta = with stdenv.lib; {
> +    description = "Fast and exact comparison and clustering of sequences";
> +    homepage = http://metabarcoding.org/sumatra;

https?
