From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramp-workflow: init at v0.2.0+53.gf48b024
Date: Sun, 23 Feb 2020 17:20:13 +0000
Message-ID: <74782.rc383022487@nixpkgs.nixlore.dev>
In-Reply-To: <74782.patch.a287602c0fa9@nixpkgs.nixlore.dev>
References: <74782@nixpkgs.nixlore.dev> <74782.patch.a287602c0fa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74782#discussion_r383022487
X-GitHub-Login: doronbehar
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

Why not use https://github.com/paris-saclay-cds/ramp-workflow/releases/tag/0.3.1 ?
