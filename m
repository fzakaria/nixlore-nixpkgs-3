From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.aplpy: init at 2.0.3
Date: Thu, 14 Mar 2019 08:44:00 +0000
Message-ID: <55711.rc265465314@nixpkgs.nixlore.dev>
In-Reply-To: <55711.rc265366245@nixpkgs.nixlore.dev>
References: <55711@nixpkgs.nixlore.dev> <55711.rc265366245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55711#discussion_r265465314
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy-helpers/default.nix b/pkgs/development/python-modules/astropy-helpers/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "37caf1f21bfdf653f7bb9f5b070dc1bb59cd70c0e09f9c5742401f57400a6e52";
> +  };
> +
> +  meta = with lib; {
> +    description = "Utilities for building and installing Astropy, Astropy affiliated packages, and their respective documentation.";

I've removed the period at the end of `meta.description`.
