From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vvvvvv: init at 2.3-git-2a514b2
Date: Thu, 23 Jan 2020 11:25:06 +0000
Message-ID: <78319.rc370063952@nixpkgs.nixlore.dev>
In-Reply-To: <78319@nixpkgs.nixlore.dev>
References: <78319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78319#discussion_r370063952
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    '';
> +  } else fetchurl {
> +    url = https://thelettervsixtim.es/makeandplay/data.zip;
> +    sha256 = "1q2pzscrglmwfgdl8yj300wymwskh51iq66l4xcd0qk0q3g3rbkg";
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "vvvvvv";
> +  version = "2.3-git-2a514b2";

Please use the date of the commit instead of a fragment of the commit id.
