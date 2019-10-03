From: "Abbie5" <Abbie5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3-nocsd: init at 3.0.1
Date: Thu, 03 Oct 2019 18:21:39 +0000
Message-ID: <70030.rc331184568@nixpkgs.nixlore.dev>
In-Reply-To: <70030.rc330788174@nixpkgs.nixlore.dev>
References: <70030@nixpkgs.nixlore.dev> <70030.rc330788174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70030#discussion_r331184568
X-GitHub-Login: Abbie5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk3-nocsd/default.nix b/pkgs/development/libraries/gtk3-nocsd/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ZaWertun";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "035rrn9jq9bdfkmmj6xl4q8paqx7xf3hxsw6gslgk86sh7x56lvi";
> +  };
> +
> +  nativeBuildInputs = [

Applied
