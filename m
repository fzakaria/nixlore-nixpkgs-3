From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sasview: unstable -> 4.2.0
Date: Tue, 16 Oct 2018 15:15:17 +0000
Message-ID: <48565.rc225585674@nixpkgs.nixlore.dev>
In-Reply-To: <48565.patch.b8e6e15e0605@nixpkgs.nixlore.dev>
References: <48565@nixpkgs.nixlore.dev> <48565.patch.b8e6e15e0605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48565#discussion_r225585674
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sasmodels/default.nix b/pkgs/development/python-modules/sasmodels/default.nix
> @@ -3,14 +3,14 @@
> [...]
> +  version = "v0.98";
>  
>    src = fetchFromGitHub {
>      owner = "SasView";
>      repo = "sasmodels";
> -    rev = "33969b656596e8b6cc8ce934cd1f8062f7b11cf2";
> -    sha256 = "00rvhafg08qvx0k9mzn1ppdkc9i5yfn2gr3hidrf416srf8zgb85";
> +    rev = "v0.98";

same as above.
