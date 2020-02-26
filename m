From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramp-workflow: init at v0.2.0+53.gf48b024
Date: Wed, 26 Feb 2020 07:41:44 +0000
Message-ID: <74782.rc384317111@nixpkgs.nixlore.dev>
In-Reply-To: <74782.rc383022487@nixpkgs.nixlore.dev>
References: <74782@nixpkgs.nixlore.dev> <74782.rc383022487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74782#discussion_r384317111
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ramp-workflow/default.nix b/pkgs/development/python-modules/ramp-workflow/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, joblib
> +, Keras
> +, tensorflow
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ramp-workflow";
> +  version = "v0.2.0+53.gf48b024";

Yes, I should update.
