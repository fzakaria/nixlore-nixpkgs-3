From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minc2-simple: init at 2018-12-20
Date: Sat, 05 Jan 2019 12:07:08 +0000
Message-ID: <51094.rc245475956@nixpkgs.nixlore.dev>
In-Reply-To: <51094.patch.c6ba26f5b04e@nixpkgs.nixlore.dev>
References: <51094@nixpkgs.nixlore.dev> <51094.patch.c6ba26f5b04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51094#discussion_r245475956
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/minc2-simple/default.nix b/pkgs/development/libraries/minc2-simple/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner  = "vfonov";
> +    repo   = pname;
> +    rev    = "e04414eb74052d8a6f9fb4bedda7f0894e86ac82";
> +    sha256 = "1miy942ibbcikg0k45d7342ags2gpr29rvhvspwxqgv2jnpcwg05";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ libminc ];

why propagate?
