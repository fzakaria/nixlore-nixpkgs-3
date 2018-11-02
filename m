From: "jqueiroz" <jqueiroz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpbkdf2: init at 0.2
Date: Fri, 02 Nov 2018 11:31:14 +0000
Message-ID: <47988.rc230343853@nixpkgs.nixlore.dev>
In-Reply-To: <47988.rc229765227@nixpkgs.nixlore.dev>
References: <47988@nixpkgs.nixlore.dev> <47988.rc229765227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47988#discussion_r230343853
X-GitHub-Login: jqueiroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpbkdf2/default.nix b/pkgs/development/python-modules/fastpbkdf2/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "fastpbkdf2";
> +  version = "0.2";
> +  src = fetchFromGitHub {
> +    owner  = "Ayrx";
> +    repo   = "python-fastpbkdf2";
> +    rev    = "5c4ff9064c78770519db7e28c61a08eb926fecec";

Changed, thanks for the suggestion.
