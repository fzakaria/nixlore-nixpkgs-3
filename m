From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.cohttp-async: init at 2.5.1
Date: Sat, 25 Jul 2020 17:01:18 +0000
Message-ID: <88886.rc460423681@nixpkgs.nixlore.dev>
In-Reply-To: <88886.rc460378674@nixpkgs.nixlore.dev>
References: <88886@nixpkgs.nixlore.dev> <88886.rc460378674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88886#discussion_r460423681
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
> @@ -0,0 +1,20 @@
> [...]
> +else
> +
> +	buildDunePackage {
> +		pname = "cohttp-async";
> +		useDune2 = true;
> +		inherit (cohttp) version src;
> +
> +		buildInputs = [ uri ppx_sexp_conv ];

Thanks, done!
