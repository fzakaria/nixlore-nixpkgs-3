From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypandoc: 1.4 -> 2019-03-01
Date: Sat, 02 Mar 2019 07:58:21 +0000
Message-ID: <56592.rc261818347@nixpkgs.nixlore.dev>
In-Reply-To: <56592.patch.de8d16f0c773@nixpkgs.nixlore.dev>
References: <56592@nixpkgs.nixlore.dev> <56592.patch.de8d16f0c773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56592#discussion_r261818347
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -1,33 +1,33 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "e914e6d5f84a76764887e4d909b09d63308725f0cbb5293872c2c92f07c11a5b";
> +  src = fetchFromGitHub {
> +    owner = "bebraw";
> +    repo = "pypandoc";
> +    rev = "87912f0f17e0a71c1160008df708c876d32e5819";

Why a seemingly arbitrary commit?
