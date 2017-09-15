From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: 2.6.3 -> 3.9.1
Date: Fri, 15 Sep 2017 10:19:54 +0000
Message-ID: <29404.rc139113602@nixpkgs.nixlore.dev>
In-Reply-To: <29404.patch.aa548b424200@nixpkgs.nixlore.dev>
References: <29404@nixpkgs.nixlore.dev> <29404.patch.aa548b424200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29404#discussion_r139113602
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5596,6 +5596,15 @@ in {
>      buildInputs = with self; [ fudge_9 nose ];
>    };
>  
> +  faulthandler = buildPythonPackage rec {
> +    name = "faulthandler-${version}";
> +    version = "2.6";
> +    src = pkgs.fetchurl {

fetchPypi
