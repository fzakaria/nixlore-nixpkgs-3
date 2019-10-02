From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3-nocsd: init at 3.0.1
Date: Wed, 02 Oct 2019 21:48:58 +0000
Message-ID: <70030.rc330787100@nixpkgs.nixlore.dev>
In-Reply-To: <70030.patch.a6820ca6d74c@nixpkgs.nixlore.dev>
References: <70030@nixpkgs.nixlore.dev> <70030.patch.a6820ca6d74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70030#discussion_r330787100
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk3-nocsd/default.nix b/pkgs/development/libraries/gtk3-nocsd/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "gtk3-nocsd";
> +  version = "3.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ZaWertun";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
