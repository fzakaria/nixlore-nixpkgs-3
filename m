From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.panel: 1.10.0 -> 1.11.2, python3Packages.panel-material-ui: 0.16.7 -> 0.17.0
Date: Sat, 19 Dec 2026 03:14:37 +0000
Message-ID: <599003.rc4985896365@nixpkgs.nixlore.dev>
In-Reply-To: <599003.rc4845454787@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev> <599003.rc4845454787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003#discussion_r4985896365
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panel-material-ui/default.nix b/pkgs/development/python-modules/panel-material-ui/default.nix
> @@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
>    postPatch = ''
>      # panel is only needed at build time to compile the JS bundle
>      substituteInPlace pyproject.toml \
> -      --replace-fail '"panel >=1.9.0", ' ""
> +      --replace-fail "'panel >=1.10.0', " ""

I now use sed.
