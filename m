From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxfort: unstable-2019-09-19 -> unstable-2019-10-09
Date: Wed, 13 Nov 2019 17:52:05 +0000
Message-ID: <73037.rc345908190@nixpkgs.nixlore.dev>
In-Reply-To: <73037.patch.5c1daebdfb6b@nixpkgs.nixlore.dev>
References: <73037@nixpkgs.nixlore.dev> <73037.patch.5c1daebdfb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73037#discussion_r345908190
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -1,31 +1,35 @@
> [...]
>      repo = "BoxFort";
> -    rev = "926bd4ce968592dbbba97ec1bb9aeca3edf29b0d";
> -    sha256 = "0mzy4f8qij6ckn5578y3l4rni2470pdkjy5xww7ak99l1kh3p3v6";
> +    rev = "356f047db08b7344ea7980576b705e65b9fc8772";
> +    sha256 = "1p0llz7n0p5gzpvqszmra9p88vnr0j88sp5ixhgbfz89bswg62ss";
>    };
>  
>    enableParallelBuilding = true;

Not necessary, meson builds in parallel by default.
