From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 1.11.4 -> 1.12.1
Date: Sat, 01 Apr 2017 13:31:04 +0000
Message-ID: <24527.rc109285031@nixpkgs.nixlore.dev>
In-Reply-To: <24527.patch.176a59b24cdd@nixpkgs.nixlore.dev>
References: <24527@nixpkgs.nixlore.dev> <24527.patch.176a59b24cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24527#discussion_r109285031
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    name = "iosevka-${version}";
> -  version = "1.11.4";
> +  version = "1.12.0";
>  
>    buildInputs = [ unzip ];
>  
>    src = fetchurl {
> -    url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/01-iosevka-${version}.zip";

Try to use fetchFromGitHub if you can; also wouldn't need unzip as a dep
