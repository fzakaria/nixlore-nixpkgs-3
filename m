From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: init 0.6.3-beta
Date: Wed, 19 Jun 2019 12:25:21 +0000
Message-ID: <63488.rc295268105@nixpkgs.nixlore.dev>
In-Reply-To: <63488.patch.b8b71aaaf97a@nixpkgs.nixlore.dev>
References: <63488@nixpkgs.nixlore.dev> <63488.patch.b8b71aaaf97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63488#discussion_r295268105
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/octopus/default.nix b/pkgs/applications/science/biology/octopus/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mkdir $out/bin
> +    mv $out/octopus $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Bayesian haplotype-based mutation calling.";
> +    license = licenses.mit;
> +    homepage = https://github.com/luntergroup/octopus;

Please consider using quotes.
