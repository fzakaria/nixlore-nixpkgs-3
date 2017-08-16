From: "rybern" <rybern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poretools: init at 0.6.0
Date: Wed, 16 Aug 2017 19:44:16 +0000
Message-ID: <28320.rc133547962@nixpkgs.nixlore.dev>
In-Reply-To: <28320.rc133545149@nixpkgs.nixlore.dev>
References: <28320@nixpkgs.nixlore.dev> <28320.rc133545149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28320#discussion_r133547962
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/poretools/default.nix b/pkgs/applications/science/biology/poretools/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +pythonPackages.buildPythonPackage rec {
> +  pname = "poretools";
> +  version = "0.6.0";
> +  name = "${pname}-${version}";
> +
> +  src = fetchgit {
> +    url = "git://github.com/arq5x/${pname}";

Fixed, thanks for the suggestion.
