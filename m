From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faudio, wine, vkd3d: add faudio 19.10 and vkd3d 1.1 to wine
Date: Wed, 18 Sep 2019 04:56:00 +0000
Message-ID: <68952.rc325481929@nixpkgs.nixlore.dev>
In-Reply-To: <68952.patch.2ffb08550f9c@nixpkgs.nixlore.dev>
References: <68952@nixpkgs.nixlore.dev> <68952.patch.2ffb08550f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68952#discussion_r325481929
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/faudio/default.nix b/pkgs/development/libraries/faudio/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "19.09";
> +    sha256 = "0fagik55jmy3qmb27nhg0zxash1ahfkxphx8m8gs0pimqqrdrd9d";
> +  };
> +
> +	nativeBuildInputs = [cmake SDL2];
> +
> +  meta = with stdenv.lib; {
> +    description = "Reproduce the window's XAudio library";

I guess «DirectX» is a better reference than «MS Windows», and «window's» is just a typo in this context.
