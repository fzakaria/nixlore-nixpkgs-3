From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Tue, 03 Mar 2020 21:09:41 +0000
Message-ID: <81217.rc387295009@nixpkgs.nixlore.dev>
In-Reply-To: <81217.rc386031857@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.rc386031857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r387295009
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digitalocean/default.nix b/pkgs/development/python-modules/digitalocean/default.nix
> @@ -1,23 +1,54 @@
> [...]
> -  version = "1.13.2";
> +  version = "1.15.0";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "0h4drpdsmk0b3rlvg6q6cz11k23w0swj1iddk7xdcw4m7r7c52kw";
> +  src = fetchFromGitHub {
> +    name = "python-digitalocean-${version}";

@jonringer Would you care to open an issue referencing our discussion?
