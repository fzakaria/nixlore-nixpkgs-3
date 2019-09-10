From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Tue, 10 Sep 2019 15:09:52 +0000
Message-ID: <52580.rc322801526@nixpkgs.nixlore.dev>
In-Reply-To: <52580.rc322772458@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.rc322772458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r322801526
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swagger-ui-bundle/default.nix b/pkgs/development/python-modules/swagger-ui-bundle/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    pname = "swagger_ui_bundle";
> +    inherit version;
> +    sha256 = "0v69v94mzzb63ciwpz3n8jwxqcyll3fsyx087s9k9q543zdqzbh1";
> +  };
> +
> +  # patch away unused test requirements since package contains no tests
> +  patchPhase = ''

Thanks, fixed.
