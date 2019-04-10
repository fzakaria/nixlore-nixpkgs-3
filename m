From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groove: init at 5.7.4
Date: Wed, 10 Apr 2019 00:46:30 +0000
Message-ID: <53803.rc273755152@nixpkgs.nixlore.dev>
In-Reply-To: <53803.patch.e7f021ca93be@nixpkgs.nixlore.dev>
References: <53803@nixpkgs.nixlore.dev> <53803.patch.e7f021ca93be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53803#discussion_r273755152
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/groove/default.nix b/pkgs/applications/science/programming/groove/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    icon = "groove";
> +    desktopName = "GROOVE Simulator";
> +    comment = "GRaphs for Object-Oriented VErification";
> +    categories = "Science;ComputerScience;";
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  name = "groove-${version}";

Please change to `pname = "groove";`
